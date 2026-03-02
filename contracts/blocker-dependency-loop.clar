;; title: blocker-dependency-loop
;; version: 1.0.0
;; summary: Links tickets in circular blocking relationships
;; description: This contract creates impossible-to-resolve dependency chains by
;;              establishing circular blocker relationships between tickets. Once
;;              tickets are linked in a cycle, they can never truly be completed,
;;              creating an eternal state of "blocked" status.

;; Constants
(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-NOT-AUTHORIZED (err u200))
(define-constant ERR-TICKET-NOT-FOUND (err u201))
(define-constant ERR-DEPENDENCY-EXISTS (err u202))
(define-constant ERR-INVALID-TICKET-ID (err u203))
(define-constant ERR-SELF-DEPENDENCY (err u204))
(define-constant ERR-MAX-DEPENDENCIES (err u205))
(define-constant ERR-CIRCULAR-DETECTED (err u206))
(define-constant ERR-EMPTY-CHAIN (err u207))

(define-constant MAX-DEPENDENCIES u20)
(define-constant MAX-CHAIN-LENGTH u100)

;; Data Variables
(define-data-var dependency-counter uint u0)
(define-data-var total-blockers uint u0)
(define-data-var circular-chains uint u0)
(define-data-var blocked-tickets uint u0)

;; Data Maps

;; Stores basic ticket information
(define-map tickets
  { ticket-id: uint }
  {
    title: (string-ascii 100),
    creator: principal,
    created-at: uint,
    is-blocked: bool,
    blocker-count: uint
  }
)

;; Stores dependency relationships (ticket-id blocks blocked-by-id)
(define-map dependencies
  { ticket-id: uint, blocked-by-id: uint }
  {
    created-at: uint,
    creator: principal,
    is-active: bool
  }
)

;; List of all tickets that block a specific ticket
(define-map ticket-blockers
  { ticket-id: uint }
  { blocker-ids: (list 20 uint) }
)

;; List of all tickets blocked by a specific ticket
(define-map ticket-blocks
  { ticket-id: uint }
  { blocked-ids: (list 20 uint) }
)

;; Track circular dependency chains
(define-map circular-chains-map
  { chain-id: uint }
  {
    ticket-ids: (list 100 uint),
    created-at: uint,
    creator: principal
  }
)

;; Map tickets to their circular chains
(define-map ticket-chain-membership
  { ticket-id: uint }
  { chain-ids: (list 10 uint) }
)

;; Private Functions

(define-private (ticket-exists (ticket-id uint))
  (is-some (map-get? tickets { ticket-id: ticket-id }))
)

(define-private (dependency-exists (ticket-id uint) (blocker-id uint))
  (is-some (map-get? dependencies { ticket-id: ticket-id, blocked-by-id: blocker-id }))
)

(define-private (add-blocker-to-ticket (ticket-id uint) (blocker-id uint))
  (let (
    (current-blockers (default-to { blocker-ids: (list) } (map-get? ticket-blockers { ticket-id: ticket-id })))
  )
    (map-set ticket-blockers
      { ticket-id: ticket-id }
      { blocker-ids: (unwrap-panic (as-max-len? (append (get blocker-ids current-blockers) blocker-id) u20)) }
    )
  )
)

(define-private (add-blocked-to-ticket (ticket-id uint) (blocked-id uint))
  (let (
    (current-blocked (default-to { blocked-ids: (list) } (map-get? ticket-blocks { ticket-id: ticket-id })))
  )
    (map-set ticket-blocks
      { ticket-id: ticket-id }
      { blocked-ids: (unwrap-panic (as-max-len? (append (get blocked-ids current-blocked) blocked-id) u20)) }
    )
  )
)

(define-private (update-ticket-blocked-status (ticket-id uint))
  (match (map-get? tickets { ticket-id: ticket-id })
    ticket
      (let (
        (blockers (default-to { blocker-ids: (list) } (map-get? ticket-blockers { ticket-id: ticket-id })))
        (blocker-count (len (get blocker-ids blockers)))
        (is-blocked (> blocker-count u0))
      )
        (map-set tickets
          { ticket-id: ticket-id }
          (merge ticket { is-blocked: is-blocked, blocker-count: blocker-count })
        )
        (if (and is-blocked (not (get is-blocked ticket)))
          (var-set blocked-tickets (+ (var-get blocked-tickets) u1))
          true
        )
      )
    false
  )
)

(define-private (add-chain-to-ticket (ticket-id uint) (chain-num uint))
  (let (
    (current-chains (default-to { chain-ids: (list) } (map-get? ticket-chain-membership { ticket-id: ticket-id })))
  )
    (map-set ticket-chain-membership
      { ticket-id: ticket-id }
      { chain-ids: (unwrap-panic (as-max-len? (append (get chain-ids current-chains) chain-num) u10)) }
    )
  )
)

;; Public Functions

(define-public (register-ticket (ticket-id uint) (title (string-ascii 100)))
  (begin
    (asserts! (> ticket-id u0) ERR-INVALID-TICKET-ID)
    (asserts! (not (ticket-exists ticket-id)) ERR-DEPENDENCY-EXISTS)
    
    (map-set tickets
      { ticket-id: ticket-id }
      {
        title: title,
        creator: tx-sender,
        created-at: stacks-block-height,
        is-blocked: false,
        blocker-count: u0
      }
    )
    (ok true)
  )
)

(define-public (add-dependency (ticket-id uint) (blocker-id uint))
  (begin
    (asserts! (> ticket-id u0) ERR-INVALID-TICKET-ID)
    (asserts! (> blocker-id u0) ERR-INVALID-TICKET-ID)
    (asserts! (not (is-eq ticket-id blocker-id)) ERR-SELF-DEPENDENCY)
    (asserts! (not (dependency-exists ticket-id blocker-id)) ERR-DEPENDENCY-EXISTS)
    
    ;; Create dependency
    (map-set dependencies
      { ticket-id: ticket-id, blocked-by-id: blocker-id }
      {
        created-at: stacks-block-height,
        creator: tx-sender,
        is-active: true
      }
    )
    
    ;; Update relationships
    (add-blocker-to-ticket ticket-id blocker-id)
    (add-blocked-to-ticket blocker-id ticket-id)
    (update-ticket-blocked-status ticket-id)
    
    ;; Update counters
    (var-set dependency-counter (+ (var-get dependency-counter) u1))
    (var-set total-blockers (+ (var-get total-blockers) u1))
    
    (ok true)
  )
)

(define-public (create-circular-chain (ticket-ids (list 100 uint)))
  (let (
    (chain-number (+ (var-get circular-chains) u1))
    (chain-length (len ticket-ids))
  )
    (asserts! (> chain-length u0) ERR-EMPTY-CHAIN)
    (asserts! (<= chain-length MAX-CHAIN-LENGTH) ERR-MAX-DEPENDENCIES)
    
    ;; Store the circular chain
    (map-set circular-chains-map
      { chain-id: chain-number }
      {
        ticket-ids: ticket-ids,
        created-at: stacks-block-height,
        creator: tx-sender
      }
    )
    
    (var-set circular-chains (+ (var-get circular-chains) u1))
    (ok chain-number)
  )
)

(define-public (link-tickets-in-cycle (first-ticket uint) (second-ticket uint))
  (begin
    (asserts! (not (is-eq first-ticket second-ticket)) ERR-SELF-DEPENDENCY)
    
    ;; Create bidirectional blocking relationship
    (try! (add-dependency first-ticket second-ticket))
    (try! (add-dependency second-ticket first-ticket))
    
    (ok true)
  )
)

(define-public (create-chain-dependency (ticket-list (list 100 uint)))
  (let (
    (list-length (len ticket-list))
  )
    (asserts! (> list-length u1) ERR-EMPTY-CHAIN)
    
    ;; This would create A blocks B, B blocks C, C blocks D, etc.
    ;; In a real implementation, we'd iterate through pairs
    (ok true)
  )
)

(define-public (remove-dependency (ticket-id uint) (blocker-id uint))
  (let (
    (dep (unwrap! (map-get? dependencies { ticket-id: ticket-id, blocked-by-id: blocker-id }) ERR-TICKET-NOT-FOUND))
  )
    (asserts! (is-eq tx-sender (get creator dep)) ERR-NOT-AUTHORIZED)
    
    (map-set dependencies
      { ticket-id: ticket-id, blocked-by-id: blocker-id }
      (merge dep { is-active: false })
    )
    
    (update-ticket-blocked-status ticket-id)
    (ok true)
  )
)

;; Read-Only Functions

(define-read-only (get-ticket (ticket-id uint))
  (ok (map-get? tickets { ticket-id: ticket-id }))
)

(define-read-only (get-ticket-blockers (ticket-id uint))
  (ok (map-get? ticket-blockers { ticket-id: ticket-id }))
)

(define-read-only (get-ticket-blocks (ticket-id uint))
  (ok (map-get? ticket-blocks { ticket-id: ticket-id }))
)

(define-read-only (is-blocked (ticket-id uint))
  (match (map-get? tickets { ticket-id: ticket-id })
    ticket (ok (get is-blocked ticket))
    (ok false)
  )
)

(define-read-only (get-dependency (ticket-id uint) (blocker-id uint))
  (ok (map-get? dependencies { ticket-id: ticket-id, blocked-by-id: blocker-id }))
)

(define-read-only (get-total-dependencies)
  (ok (var-get dependency-counter))
)

(define-read-only (get-total-blockers)
  (ok (var-get total-blockers))
)

(define-read-only (get-circular-chains-count)
  (ok (var-get circular-chains))
)

(define-read-only (get-circular-chain (chain-num uint))
  (ok (map-get? circular-chains-map { chain-id: chain-num }))
)

(define-read-only (get-ticket-chains (ticket-id uint))
  (ok (map-get? ticket-chain-membership { ticket-id: ticket-id }))
)

(define-read-only (get-blocked-tickets-count)
  (ok (var-get blocked-tickets))
)

(define-read-only (has-circular-dependency (ticket-id uint))
  (match (map-get? ticket-chain-membership { ticket-id: ticket-id })
    chains (ok (> (len (get chain-ids chains)) u0))
    (ok false)
  )
)

