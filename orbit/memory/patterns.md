# Discovered Patterns

> Confirmed patterns across multiple interactions.

<!-- Format:
## Pattern: Name
**Domain**: contracts | api | frontend | general
**Pattern**: What works
**Anti-pattern**: What doesn't
-->

## Pattern: Triple-Source Bet Detection

**Domain**: api
**Pattern**: Detect bets via WebSocket subscription + contract event listener + periodic polling. Ensures no bet is missed.
**Anti-pattern**: Relying on a single source — WebSocket can drop, events can be delayed.

## Pattern: Kelly Enforcement (Mirror On-Chain)

**Domain**: api + contracts
**Pattern**: KellyTracker.ts mirrors on-chain Kelly params and pre-validates bets before they hit the chain. Saves gas on invalid bets.
**Anti-pattern**: Only validating on-chain — wastes gas and causes bad UX on rejection.

## Pattern: Contract-First Build Order

**Domain**: general
**Pattern**: Always build contracts → DB → API → frontend. ABI must exist before API, endpoints before frontend.
**Anti-pattern**: Building frontend first then discovering contract ABI doesn't match.

## Pattern: WebSocket Event Naming

**Domain**: api + frontend
**Pattern**: UPPER_SNAKE_CASE for all WS events. Consistent schema in `types/websocket.ts`.
**Anti-pattern**: Mixed casing or undefined event types — causes silent failures.

## Pattern: Commit-Bet Separation

**Domain**: contracts
**Pattern**: commitRound() snapshots bankroll BEFORE betting opens. Prevents flash loan attacks.
**Anti-pattern**: Using live bankroll for Kelly calculations during betting — exploitable.
