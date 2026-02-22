# Decision Log

> Architectural decisions with rationale. Persists across sessions.

<!-- Format: ~50 tokens per entry max
## [YYYY-MM-DD] Title
**Context**: 1 sentence
**Decision**: 1 sentence
**Rationale**: 1 sentence
**Status**: ACTIVE | SUPERSEDED
-->

## [2026-02-22] Orbit v2: Context-First Architecture

**Context**: Orbit v1 had 18 agents (129KB), 13 commands — context waste.
**Decision**: Single orchestrator + 4 specialists. Research-first workflow. Tiered loading.
**Rationale**: Anthropic research: single-agent > multi-agent for depth. Context window is bottleneck.
**Status**: ACTIVE

## [2025-01] Kelly Criterion V4.0

**Context**: Need risk management to protect bankroll from catastrophic losses.
**Decision**: On-chain Kelly with maxIndividualProfitBP=200, maxCollectiveProfitBP=250, forced cashout.
**Rationale**: Kelly maximizes long-term growth while preventing gambler's ruin.
**Status**: ACTIVE

## [2025-01] Base Blockchain Selection

**Context**: Need L2 for low gas, high throughput, crypto-native user base.
**Decision**: Base (Coinbase L2) as primary chain, chain-agnostic architecture for future expansion.
**Rationale**: Base has strongest crypto-native ecosystem, Coinbase brand, growing TVL.
**Status**: ACTIVE

## [2025-02] XP/VIP V2 System

**Context**: Need player retention and progression beyond just crash game.
**Decision**: 6-tier system (Rookie→Admiral) with rakeback 3%→15%.
**Rationale**: Research validates tiered rakeback as most effective retention mechanic.
**Status**: ACTIVE (VALIDATED, pending implementation)

## [2025-02] Provably Fair Hash Chain

**Context**: Trust is fundamental for crypto casino — players must verify fairness.
**Decision**: Hash chain with ProvablyFair.sol, crash point derived from hash, client-verifiable.
**Rationale**: Industry standard for crash games, mathematically provable, open-source verification.
**Status**: ACTIVE (IMPLEMENTED)
