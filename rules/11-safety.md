# Safety Rules

> Smart contract security is non-negotiable. Financial code requires extreme care.

## NEVER

- Deploy contracts without ALL Foundry tests passing (unit + fuzz + invariant)
- Modify Kelly params without user approval + simulation verification
- Use `tx.origin` for authentication
- Skip reentrancy guards on value-transferring functions
- Deploy to mainnet without explicit user confirmation
- Commit private keys, seeds, or deployment secrets
- Run database migrations without user approval
- Trust client-side bet calculations
- Execute raw SQL — always use Prisma

## ALWAYS

- Run `forge test -vvv` after ANY Solidity change
- Verify Kelly limits: maxIndividualProfitBP=200, maxCollectiveProfitBP=250
- Check access control on admin/operator functions
- Use OpenZeppelin patterns for standard functionality
- Validate all bet amounts server-side against Kelly limits
- Use triple-source bet detection (WS + events + polling)
- Log all financial transactions with audit trail

## Kelly Formula (V4.0)

```
maxProfit = bankroll * maxIndividualProfitBP / 10000
forcedMultiplier = (maxProfit / betAmount) + 1.00x
effectiveCashout = min(autoCashout, forcedCashout)
```

*Orbit v2.0*
