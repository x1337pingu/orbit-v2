# Orbit v2

**Lean Web3 casino toolkit for Claude Code.** Specialized for Astro.fun (crash game on Base).

Built on the context-first architecture: research-driven development, ultra-lean rules, tiered knowledge loading, and persistent memory.

## Architecture

```
Tier 1 — ALWAYS-ON (rules, ~2000 tokens)
  Identity, safety, conventions, verification, commands reference

Tier 2 — ON-DEMAND (skills, loaded when invoked)
  /orbit, /audit, /verify, /research, /simulate, /deploy, /qa

Tier 3 — DEEP REFERENCE (knowledge base, loaded by orchestrator)
  Stack config, research index, game parameters, memory
```

## vs Orbit v1

| Metric | v1 | v2 | Reduction |
|--------|-----|-----|-----------|
| Rules (always-on) | 10.5 KB | ~4 KB | 62% |
| Agents | 129 KB (18) | ~16 KB (5) | 88% |
| Commands+Skills | 48 KB (24) | ~19 KB (7) | 60% |
| **Total** | **188 KB** | **~53 KB** | **72%** |

## Install

```bash
git clone git@github.com:x1337pingu/orbit-v2.git
cd orbit-v2
./install.sh
```

## Uninstall

```bash
./install.sh --uninstall
```

## Commands

| Command | Purpose |
|---------|---------|
| `/orbit` | Feature workflow: research check → design → build → QA |
| `/audit` | Smart contract security audit |
| `/verify` | Quick Web3 verification |
| `/research` | Consult research knowledge base |
| `/simulate` | Monte Carlo simulations |
| `/deploy` | Contract deployment workflow |
| `/qa` | Full QA suite |

## Agents

| Agent | Model | Role |
|-------|-------|------|
| orbit-orchestrator | Opus | Research check, routing, coordination |
| contract-specialist | Sonnet | Solidity, Foundry, security audit |
| fullstack-builder | Sonnet | Hono API + Next.js + Prisma |
| game-analyst | Sonnet | Kelly Criterion, economics, gamification |
| guardian | Opus | Quality gate, veto power |

## Research-Driven Development

Orbit v2 enforces Phase 0 (Research Check) before any implementation:
1. Check feature status in stack-config.json
2. Consult research-index.json for relevant studies
3. Verify locked parameters (Kelly, house edge, VIP tiers)
4. Ask user for validation on RESEARCH/EXPLORATORY items

## Coexistence

Orbit v2 uses rules 10-14. It coexists with:
- Forge (00-04)
- Cortex (20-24)

## License

MIT
