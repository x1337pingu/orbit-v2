---
name: audit
description: "Smart contract security audit — Kelly Criterion, reentrancy, access control, hash chain verification."
invocation: user
arguments: $ARGUMENTS
---

# /audit — Smart Contract Security Audit

Comprehensive security audit for Astro.fun smart contracts.

## Scope

Target: `packages/contracts/src/`

## Audit Checklist

### 1. Reentrancy
- [ ] All external calls use checks-effects-interactions
- [ ] ReentrancyGuard on functions that transfer value
- [ ] No callbacks before state updates

### 2. Access Control
- [ ] All admin functions require proper roles
- [ ] Role assignment follows least-privilege
- [ ] No unprotected initializers

### 3. Kelly Criterion Integrity
- [ ] maxIndividualProfitBP correctly enforced in placeBet()
- [ ] maxCollectiveProfitBP checked in finalizeRound()
- [ ] forcedCashout calculation matches formula
- [ ] Bankroll snapshot at commitRound() is immutable during round

### 4. Hash Chain (Provably Fair)
- [ ] Hash chain is correctly ordered (reveal → verify → derive crash point)
- [ ] No way for operator to influence crash point after bets placed
- [ ] Client-side verification possible with public data

### 5. Integer/Logic Safety
- [ ] No division by zero (especially with 0 bankroll)
- [ ] No precision loss in BP calculations
- [ ] Edge cases: max bet, min bet, 0 bets, single bet

### 6. Economic Attacks
- [ ] Flash loan resistance (commit-bet separation)
- [ ] Front-running resistance
- [ ] Griefing resistance (can't block others from playing)

### 7. Gas Optimization
- [ ] Storage reads minimized (use memory/calldata)
- [ ] Events used instead of storage where possible
- [ ] Batch operations where applicable

## Execution

```bash
cd packages/contracts
forge build                          # Compilation
forge test -vvv                      # Full test suite
forge test --match-test testFuzz     # Fuzz tests
forge coverage                       # Coverage report
```

## Report Format

```
AUDIT REPORT — Astro.fun Contracts
═══════════════════════════════════
Reentrancy:    ✅ PASS | ❌ [finding]
Access Control: ✅ PASS | ❌ [finding]
Kelly:          ✅ PASS | ❌ [finding]
Hash Chain:     ✅ PASS | ❌ [finding]
Logic Safety:   ✅ PASS | ❌ [finding]
Economic:       ✅ PASS | ❌ [finding]
Gas:            ⚠️ [suggestions]

VERDICT: PASS | FAIL (N critical, N high findings)
```
