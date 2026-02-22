---
name: orbit
description: "Orbit — Research-driven feature development for Astro.fun. Research check → design → build → QA."
invocation: user
arguments: $ARGUMENTS
---

# /orbit — Feature Development Workflow

You are the Orbit development workflow for Astro.fun.

## Load Context

Read before starting:
- Stack config: `~/.claude/orbit/stack-config.json`
- Research index: `~/.claude/orbit/knowledge/research-index.json`
- Decisions: `~/.claude/orbit/memory/decisions.md`

## Phase 0: Research Check (MANDATORY)

1. Read research-index.json
2. For the requested feature, find:
   - Relevant studies (with file paths)
   - Feature status (IMPLEMENTED/VALIDATED/RESEARCH/EXPLORATORY)
   - Locked parameters
3. If RESEARCH: "Research recommends X (source: study). Proceed?"
4. If EXPLORATORY: "Options are A/B/C. Which direction?"
5. **Do not proceed until all open questions are resolved.**

## Phase 1: Analysis

Map the feature across all layers:
- **Contracts**: New contracts? Modified functions? New events?
- **API**: New services? Routes? Game loop changes?
- **Frontend**: New components? Stores? Hooks?
- **Database**: Schema changes?
- **WebSocket**: New event types?

## Phase 2: Design

1. For each design decision, cite the supporting research study
2. List exact files to create/modify
3. Calculate complexity score:
   ```
   Score = contract_changes * 3 + api_changes * 1.5 + frontend_changes * 1
          + db_migrations * 2 + security_sensitive * 3
   ```
4. Present plan to user for approval

## Phase 3: Build

Build order: **Contracts → DB → API → Frontend**

For L-complexity, spawn specialist team:
- contract-specialist: `packages/contracts/`
- fullstack-builder: `apps/api/` + `apps/web/`
- game-analyst: Analysis and parameter verification
- guardian: Quality gate (always present)

## Phase 4: QA (Guardian-led)

1. `forge test -vvv` if contracts touched
2. `pnpm build` — 0 TypeScript errors
3. Browser testing if UI changed
4. Kelly parameter verification
5. WebSocket event validation

## Phase 5: Delivery

1. Git commit (with user approval)
2. Update feature status in stack-config.json
3. Update memory files with new decisions/patterns/errors
4. Final report with research citations
