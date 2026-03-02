# Jira Ticket Bermuda Triangle

## Overview

The **Jira Ticket Bermuda Triangle** is a decentralized smart contract system built on Stacks blockchain using Clarity. This project implements an autonomous ticket management system that creates mysterious and chaotic behaviors in project management workflows.

## Project Description

This system simulates the notorious phenomenon where tickets mysteriously disappear into "In Progress" status forever, never to be completed. It consists of two core smart contracts that work together to create infinite complexity and circular dependencies in project backlogs.

### Core Contracts

#### 1. Backlog Singularity Generator (`backlog-singularity-generator.clar`)
Creates infinite ticket density at the bottom of the backlog. This contract implements a self-perpetuating ticket creation mechanism that ensures backlogs grow exponentially over time. Key features include:
- Automatic ticket spawning based on backlog depth
- Priority inversion mechanisms
- Exponential complexity growth algorithms
- Self-replicating ticket patterns

#### 2. Blocker Dependency Loop (`blocker-dependency-loop.clar`)
Links tickets in circular blocking relationships, creating impossible-to-resolve dependency chains. This contract ensures that tickets can never truly be completed by establishing cyclic dependencies. Key features include:
- Circular dependency chain creation
- Multi-ticket blocking relationships
- Dependency cycle detection (for creation, not resolution)
- Automatic blocker assignment

## Technical Architecture

### Technology Stack
- **Blockchain:** Stacks
- **Smart Contract Language:** Clarity
- **Development Framework:** Clarinet
- **Testing:** Clarinet test suite

### Smart Contract Design
Both contracts are designed to be standalone with no cross-contract calls or trait dependencies. They utilize:
- Clarity native data types (uint, principal, string-ascii, bool)
- Maps for state storage
- Public functions for external interactions
- Private functions for internal logic
- Read-only functions for state queries

## Features

### Backlog Singularity Generator
- **Ticket Creation**: Spawn new tickets with exponentially increasing complexity
- **Priority Management**: Automatic priority assignment and adjustment
- **Ticket Tracking**: Comprehensive ticket state management
- **Statistics**: Real-time backlog metrics and analytics

### Blocker Dependency Loop
- **Dependency Management**: Create and track ticket dependencies
- **Circular Linking**: Establish circular blocker relationships
- **Cycle Detection**: Identify dependency cycles
- **Blocker Resolution**: Track (but never resolve) blocking relationships

## Getting Started

### Prerequisites
- [Clarinet](https://github.com/hirosystems/clarinet) installed
- Node.js and npm (for running tests)
- Git

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd Jira-Ticket-Bermuda-Triangle
```

2. Install dependencies:
```bash
npm install
```

3. Check contract syntax:
```bash
clarinet check
```

4. Run tests:
```bash
clarinet test
```

## Usage

### Deploying Contracts

Deploy the contracts to testnet or mainnet using Clarinet:

```bash
clarinet deploy --testnet
```

### Interacting with Contracts

#### Creating Tickets (Backlog Singularity Generator)
```clarity
(contract-call? .backlog-singularity-generator create-ticket 
  u100 
  "Implement feature X" 
  "High priority feature request")
```

#### Creating Dependencies (Blocker Dependency Loop)
```clarity
(contract-call? .blocker-dependency-loop add-dependency 
  u1 
  u2)
```

#### Creating Circular Dependencies
```clarity
(contract-call? .blocker-dependency-loop create-circular-dependency 
  (list u1 u2 u3))
```

## Contract Functions

### Backlog Singularity Generator

**Public Functions:**
- `create-ticket`: Create a new ticket
- `update-priority`: Update ticket priority
- `spawn-related-tickets`: Generate related tickets automatically
- `increase-complexity`: Increase ticket complexity

**Read-Only Functions:**
- `get-ticket`: Retrieve ticket details
- `get-backlog-size`: Get current backlog count
- `get-complexity-score`: Calculate total complexity

### Blocker Dependency Loop

**Public Functions:**
- `add-dependency`: Add a blocker dependency
- `create-circular-dependency`: Create a circular chain
- `link-tickets`: Link multiple tickets
- `mark-blocker`: Mark a ticket as blocking another

**Read-Only Functions:**
- `is-blocked`: Check if a ticket is blocked
- `get-blockers`: Get all blockers for a ticket
- `has-circular-dependency`: Detect circular dependencies
- `get-dependency-chain`: Retrieve complete dependency chain

## Project Structure

```
Jira-Ticket-Bermuda-Triangle/
├── contracts/
│   ├── backlog-singularity-generator.clar
│   └── blocker-dependency-loop.clar
├── tests/
│   ├── backlog-singularity-generator_test.ts
│   └── blocker-dependency-loop_test.ts
├── settings/
│   ├── Devnet.toml
│   ├── Testnet.toml
│   └── Mainnet.toml
├── Clarinet.toml
├── package.json
├── README.md
└── .gitignore
```

## Testing

Run the complete test suite:

```bash
clarinet test
```

Run specific contract tests:

```bash
clarinet test tests/backlog-singularity-generator_test.ts
clarinet test tests/blocker-dependency-loop_test.ts
```

## Development

### Adding New Features

1. Create a new branch:
```bash
git checkout -b feature/new-feature
```

2. Make changes to contracts in `contracts/` directory

3. Run syntax check:
```bash
clarinet check
```

4. Write tests in `tests/` directory

5. Run tests:
```bash
clarinet test
```

6. Commit and push changes

## Contributing

Contributions are welcome! Please follow these guidelines:

1. Fork the repository
2. Create a feature branch
3. Write tests for new functionality
4. Ensure all tests pass
5. Submit a pull request

## Security Considerations

- All functions include proper authorization checks
- State modifications are protected against unauthorized access
- Input validation is implemented for all public functions
- Integer overflow protection using Clarity's safe arithmetic

## License

This project is open source and available under the MIT License.

## Contact

For questions, issues, or contributions, please open an issue on GitHub.

## Acknowledgments

- Built with Clarinet by Hiro Systems
- Powered by Stacks blockchain
- Inspired by the chaos of real-world project management

---

**Note:** This project is for educational and entertainment purposes. It demonstrates advanced Clarity programming concepts including state management, data structures, and blockchain-based logic.
