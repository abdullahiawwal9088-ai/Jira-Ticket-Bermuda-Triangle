# Jira-Ticket-Bermuda-Triangle

> Makes tickets mysteriously disappear into 'In Progress' status forever.

## Overview

The Jira-Ticket-Bermuda-Triangle is a Clarity smart contract system designed to simulate the chaotic nature of project management where tickets mysteriously get lost in endless workflows. This system demonstrates blockchain-based ticket management with two core contracts that create humorous yet functional ticket lifecycle behaviors.

## Architecture

This project consists of two main smart contracts:

### 1. Backlog Singularity Generator
Creates infinite ticket density at the bottom of the backlog. This contract manages ticket creation and accumulation, simulating the real-world phenomenon where tickets pile up endlessly in the backlog without resolution.

**Key Features:**
- Ticket creation with priority levels
- Backlog depth tracking
- Ticket density calculation
- Automatic ticket aging
- Status management

### 2. Blocker Dependency Loop
Links tickets in circular blocking relationships. This contract handles ticket dependencies and creates circular blocking scenarios that prevent tickets from ever being resolved.

**Key Features:**
- Dependency relationship mapping
- Circular dependency detection
- Blocker status tracking
- Dependency chain management
- Resolution prevention mechanisms

## Technical Stack

- **Language:** Clarity
- **Framework:** Clarinet
- **Blockchain:** Stacks
- **Testing:** Vitest

## Smart Contract Features

### Data Structures
- Ticket records with metadata
- Priority queues
- Dependency graphs
- Status tracking maps
- User associations

### Functions
- Ticket creation and management
- Dependency linking
- Status transitions
- Query operations
- Administrative controls

## Getting Started

### Prerequisites
- Clarinet installed ([Installation Guide](https://docs.hiro.so/clarinet/installation))
- Node.js and npm
- Stacks wallet for testing

### Installation

```bash
# Clone the repository
git clone <repository-url>
cd Jira-Ticket-Bermuda-Triangle

# Install dependencies
npm install

# Check contract syntax
clarinet check

# Run tests
npm test
```

### Development

```bash
# Create a new contract
clarinet contract new <contract-name>

# Open Clarinet console
clarinet console

# Run specific tests
clarinet test
```

## Contract Usage

### Backlog Singularity Generator

```clarity
;; Create a new ticket
(contract-call? .backlog-singularity-generator create-ticket 
  "Fix critical bug" 
  u5 
  tx-sender)

;; Query backlog depth
(contract-call? .backlog-singularity-generator get-backlog-depth)
```

### Blocker Dependency Loop

```clarity
;; Link tickets with dependency
(contract-call? .blocker-dependency-loop create-dependency 
  u1 
  u2 
  tx-sender)

;; Check for circular dependencies
(contract-call? .blocker-dependency-loop detect-circular-dependency u1)
```

## Testing

The project includes comprehensive test suites for both contracts:

```bash
# Run all tests
npm test

# Run with coverage
npm run test:coverage

# Run specific test file
npm test backlog-singularity-generator
```

## Project Structure

```
Jira-Ticket-Bermuda-Triangle/
├── contracts/
│   ├── backlog-singularity-generator.clar
│   └── blocker-dependency-loop.clar
├── tests/
│   ├── backlog-singularity-generator.test.ts
│   └── blocker-dependency-loop.test.ts
├── settings/
│   ├── Devnet.toml
│   ├── Testnet.toml
│   └── Mainnet.toml
├── Clarinet.toml
├── package.json
└── README.md
```

## Security Considerations

- All ticket operations require proper authentication
- Principal-based access control
- Input validation on all public functions
- Protection against integer overflow/underflow
- Circular dependency prevention

## Deployment

### Devnet
```bash
clarinet integrate
```

### Testnet
```bash
clarinet publish --testnet
```

### Mainnet
```bash
clarinet publish --mainnet
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests and linting
5. Submit a pull request

## License

MIT License - Feel free to use this project for educational purposes.

## Support

For issues, questions, or contributions, please open an issue in the repository.

## Acknowledgments

- Built with Clarinet by Hiro Systems
- Inspired by real-world project management chaos
- Powered by the Stacks blockchain

---

**Note:** This is a demonstration project showcasing Clarity smart contract development. The humorous theme illustrates common patterns in ticket management systems while providing functional blockchain-based implementations.
