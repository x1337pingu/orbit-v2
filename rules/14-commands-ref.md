# Commands Reference

> Available skills loaded on-demand when invoked.

| Command | Purpose |
|---------|---------|
| `/orbit` | Feature workflow: research check → design → build → QA |
| `/audit` | Smart contract security audit |
| `/verify` | Quick Web3 verification (contracts + build + browser) |
| `/research` | Consult research knowledge base |
| `/simulate` | Monte Carlo simulations for game math |
| `/deploy` | Contract deployment workflow (testnet/mainnet) |
| `/qa` | Full QA: contracts + browser + WebSocket + wallet flows |

## Specialist Agents (L-complexity only)

| Agent | Domain |
|-------|--------|
| contract-specialist | Solidity, Foundry, audit, gas optimization |
| fullstack-builder | Hono API + Next.js frontend + Prisma DB |
| game-analyst | Kelly Criterion, economics, VIP, jackpots |
| guardian | Quality gate, veto power, parameter verification |

## Quick Commands

```bash
cd packages/contracts && forge test -vvv   # Contract tests
cd packages/contracts && forge coverage     # Coverage
pnpm build                                  # Full monorepo build
pnpm dev                                    # Dev servers
```

*Orbit v2.0*
