# Side-Bet Contract Template

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title {SideBetName} Side Bet
/// @notice Side bet for the crash game
contract {SideBetName}SideBet {
    // Per side-bet-implementation-guide.html:
    // 1. Define bet parameters
    // 2. Calculate house edge
    // 3. Integrate with CrashGame.sol round lifecycle
    // 4. Settle after round finalization

    error InvalidBet();
    error RoundNotFinalized();

    event SideBetPlaced(uint256 indexed roundId, address indexed player, uint256 amount, bytes32 prediction);
    event SideBetSettled(uint256 indexed roundId, address indexed player, uint256 payout);

    // TODO: Implement based on side-bet-ecosystem-study.html
}
```

## Reference
- Study: `docs/technical/side-bet-ecosystem-study.html`
- Implementation: `docs/technical/side-bet-implementation-guide.html`
- Simulation: `research/simulations/side-bet-simulation.py`
