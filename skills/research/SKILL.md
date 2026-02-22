---
name: research
description: "Consult and synthesize Astro.fun research knowledge base. Use --status for Feature Readiness Matrix."
invocation: user
arguments: $ARGUMENTS
---

# /research — Research Knowledge Base

Consult the Astro.fun research library to inform development decisions.

## Usage

```
/research [topic]              # Search research on topic
/research --status             # Feature Readiness Matrix
/research --index              # Full research index
```

## Load Context

1. Read `~/.claude/orbit/knowledge/research-index.json`
2. Read `~/.claude/orbit/stack-config.json` → feature_readiness

## Mode: Topic Search

1. Search research-index.json for matching studies
2. For each relevant study:
   - Show title, status, file path
   - Read the study (or summary) from the Astro.fun research directory
   - Extract key findings relevant to the query
3. Synthesize findings into a brief:
   - What the research says
   - Key parameters/numbers
   - Status (IMPLEMENTED/VALIDATED/RESEARCH/EXPLORATORY)
   - Recommendation

## Mode: --status (Feature Readiness Matrix)

Display all features from stack-config.json feature_readiness:

```
Feature Readiness Matrix — Astro.fun
═════════════════════════════════════
IMPLEMENTED:
  ✅ Crash Game Core (V4.0 Kelly)
  ✅ Provably Fair (hash chain)
  ✅ Chat System
  ✅ Leaderboard

VALIDATED (ready to build):
  🟢 XP/VIP System V2 (6 tiers)
  🟢 Progressive Jackpot (unified model)

RESEARCH (needs team validation):
  🟡 Bankroll LP V2 (ERC-4626 vault)
  🟡 Insurance Model

EXPLORATORY (needs direction):
  🔴 Referral System
  🔴 Risk Score Weighting
  🔴 Progressive House Edge
```

## Mode: --index

List all research studies with paths and status.

## Research Directory

All research files are in `/home/agent/Claude/Astro.fun/`:
- `docs/technical/` — Technical studies
- `research/gamification/` — VIP, XP, jackpots
- `research/security-audit-research/` — Security
- `research/simulations/` — Monte Carlo scripts
- `research/market-data/` — Market analysis
- `research/behavioral-data/` — Player psychology
