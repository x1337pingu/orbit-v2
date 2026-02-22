---
name: verify
description: "Quick Web3 verification — contracts, TypeScript build, browser, WebSocket, contract state."
invocation: user
arguments: $ARGUMENTS
---

# /verify — Quick Web3 Verification

Fast verification across all Astro.fun layers.

## Steps

### 1. Contracts (if source changed)
```bash
cd /home/agent/Claude/Astro.fun/bustabit/packages/contracts
forge build && forge test --summary
```

### 2. TypeScript Build
```bash
cd /home/agent/Claude/Astro.fun/bustabit
pnpm build
```

### 3. Browser (if URL provided)
1. Navigate to URL
2. Check console: 0 JavaScript errors
3. Check network: no 4xx/5xx
4. Take screenshot, analyze layout

### 4. WebSocket (if game running)
- Connection establishes
- Events received (ROUND_STARTED, MULTIPLIER_TICK, etc.)

### 5. Contract State
- Kelly params: maxIndividualProfitBP=200, maxCollectiveProfitBP=250
- houseEdgeDivisor=33

## Report

```
VERIFY — Astro.fun
──────────────────
Contracts: ✅ forge test (X passed)
Build:     ✅ pnpm build OK
Console:   ✅ Clean
WebSocket: ✅ Events flowing
Kelly:     ✅ Params verified
──────────────────
VERDICT: ✅ PASS | ❌ FAIL
```
