---
name: qa
description: "Full Web3 QA suite — smart contracts, browser testing, WebSocket validation, wallet flows."
invocation: user
arguments: $ARGUMENTS
---

# /qa — Web3 QA Suite

Comprehensive QA for Astro.fun across all layers.

## Phase 1: Smart Contracts

```bash
cd packages/contracts
forge test -vvv                     # All tests
forge test --match-test testFuzz    # Fuzz tests
forge coverage                      # Coverage
```

Check:
- All tests pass (unit + fuzz + invariant + integration)
- No coverage regression
- Gas costs reasonable

## Phase 2: TypeScript Build

```bash
cd /home/agent/Claude/Astro.fun/bustabit
pnpm build
```
Must complete with 0 errors.

## Phase 3: Browser Testing

Navigate to app URL and test:
1. **Console**: 0 JavaScript errors
2. **Network**: No 4xx/5xx
3. **Game page**: Multiplier chart renders
4. **Bet controls**: Input fields, buttons functional
5. **Responsive**: Check 375px and 1440px

## Phase 4: WebSocket Validation

- Connection lifecycle: connect → events → reconnect → disconnect
- Event types match `types/websocket.ts` schema
- Event ordering: ROUND_STARTED → BETTING_CLOSED → MULTIPLIER_TICK → CRASHED → ROUND_FINALIZED
- Broadcast reaches all clients

## Phase 5: Wallet Flows

- Wallet connect (Privy)
- Wallet disconnect
- Balance display
- Bet placement flow
- Cashout flow

## Phase 6: Parameter Verification

Cross-check with game-parameters.json:
- Kelly: maxIndividualProfitBP=200, maxCollectiveProfitBP=250
- House edge: divisor=33
- VIP tiers: 3%/5%/7%/10%/12%/15%

## Report

```
QA REPORT — Astro.fun
═════════════════════
Contracts:  ✅ X tests passed, 0 failures
Build:      ✅ 0 TypeScript errors
Browser:    ✅ Console clean, network clean
WebSocket:  ✅ Events flowing correctly
Wallet:     ✅ Connect/disconnect/balance OK
Parameters: ✅ Kelly verified, VIP verified
═════════════════════
VERDICT: PASS | FAIL
```
