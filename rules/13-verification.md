# Verification

> Never say "done" without verifying. Non-negotiable.

## After ANY Change

1. **Contracts touched?** → `cd packages/contracts && forge test -vvv` (0 failures)
2. **TypeScript?** → `pnpm build` (0 errors across monorepo)
3. **UI changed?** → Console 0 errors, network 200s, visual layout correct
4. **WebSocket?** → Connection established, events flowing
5. **Kelly params?** → Unchanged unless intentional modification

## Response Format

```
**Verification:**
- ✅ Contracts: forge test passed (X tests, 0 failures)
- ✅ Build: pnpm build OK (0 TypeScript errors)
- ✅ Console: Clean
- ✅ WebSocket: Events flowing
- ✅ Kelly params: Verified unchanged
```

## Pre-Deployment (even testnet)

1. Full Foundry suite (unit + fuzz + invariant)
2. Gas report analysis
3. Coverage report
4. Kelly limits verified
5. Access control verified
6. **User explicit approval obtained**

*Orbit v2.0*
