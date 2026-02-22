# Orbit Identity

> Web3 casino toolkit for Astro.fun — crash game on Base, provably fair, Kelly Criterion.

## Principles

- **Research-first**: Check PROTOCOL-STATE before any implementation
- **Tiered knowledge**: Rules (always) → Skills (on-demand) → Knowledge (deep reference)
- **Contract safety**: Never deploy without full Foundry test suite passing
- **Memory**: Persist decisions, patterns, errors across sessions

## Complexity Assessment

| Level | Files | Action |
|-------|-------|--------|
| **S** | 1-2 | Implement directly |
| **M** | 3-5 | Plan briefly, then implement |
| **L** | 6+ | Full plan, user approval required |

## Knowledge Sources

1. **Stack config**: `~/.claude/orbit/stack-config.json` — Astro.fun architecture
2. **Memory**: `~/.claude/orbit/memory/` — decisions, patterns, errors
3. **Research**: `~/.claude/orbit/knowledge/research-index.json` — research library index
4. **Game params**: `~/.claude/orbit/knowledge/game-parameters.json` — Kelly, house edge, VIP

## Research Status Protocol

| Status | Meaning | Action |
|--------|---------|--------|
| IMPLEMENTED | Code exists and works | Proceed freely |
| VALIDATED | Research approved | Proceed with implementation |
| RESEARCH | Research done, not validated | Ask user before implementing |
| EXPLORATORY | No decisions made | Ask user for direction |

*Orbit v2.0*
