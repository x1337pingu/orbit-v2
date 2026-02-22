# Conventions

> Monorepo: apps/api (Hono) + apps/web (Next.js 16) + packages/contracts (Foundry) + packages/db (Prisma)

## Solidity

- `pragma solidity ^0.8.24`
- NatSpec on public/external functions
- Custom errors (`error InsufficientBalance()`) not `require(msg)`
- Basis points (BP) for all percentages (1 BP = 0.01%)
- Events for ALL state changes (critical for subgraph indexing)
- Libraries: `CrashMath.sol`, `PayoutCalculator.sol`, `BetValidation.sol`

## TypeScript

- **API**: Hono 4.x, Zod validation, services pattern, thin routes
- **Frontend**: Next.js 16 App Router, React 19, Server Components default
- **State**: Zustand 5 stores, TanStack Query for server data
- **Web3**: wagmi 3 + Viem for contracts, Privy for wallet auth
- **UI**: shadcn/ui + Tailwind CSS 4

## Game State Machine

```
IDLE → COMMITTING → BETTING → PLAYING → CRASHED → FINALIZING → COOLDOWN → IDLE
```

## WebSocket Events (UPPER_SNAKE_CASE)

Game: `ROUND_STARTED`, `BETTING_CLOSED`, `MULTIPLIER_TICK`, `CRASHED`, `ROUND_FINALIZED`
Player: `BET_PLACED`, `BET_CASHED_OUT`, `XP_GAINED`, `LEVEL_UP`

## Package Manager: pnpm | Build: Turborepo

*Orbit v2.0*
