# New Game Contract Template

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {AccessController} from "../access/AccessController.sol";

/// @title {GameName}
/// @notice {Description}
contract {GameName} {
    // --- Errors ---
    error GameNotActive();
    error InvalidBetAmount();
    error Unauthorized();

    // --- Events ---
    event GameStarted(uint256 indexed gameId);
    event BetPlaced(uint256 indexed gameId, address indexed player, uint256 amount);
    event GameResolved(uint256 indexed gameId, uint256 result);

    // --- State ---
    AccessController public immutable accessController;

    // --- Constructor ---
    constructor(address _accessController) {
        accessController = AccessController(_accessController);
    }

    // --- External Functions ---
    // TODO: Implement game logic

    // --- Internal Functions ---
    // TODO: Implement helpers
}
```

## Checklist
- [ ] Access control on admin functions
- [ ] Events for all state changes
- [ ] Reentrancy guards on value transfers
- [ ] Kelly integration if applicable
- [ ] Unit + fuzz + integration tests
