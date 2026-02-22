---
name: simulate
description: "Monte Carlo simulations for game mechanics validation — bankroll, jackpot, side-bets, Kelly stress test."
invocation: user
arguments: $ARGUMENTS
---

# /simulate — Monte Carlo Simulations

Run simulations to validate game mechanics and economic models.

## Usage

```
/simulate bankroll [rounds]    # Bankroll stress test
/simulate jackpot [rounds]     # Jackpot hit rates
/simulate side-bets [rounds]   # Side-bet house edge
/simulate kelly [rounds]       # Kelly Criterion limits
/simulate custom [description] # Custom simulation
```

Default: 1,000,000 rounds if not specified.

## Existing Simulations

| Script | Path | Purpose |
|--------|------|---------|
| side-bet-simulation.py | research/simulations/ | 10M rounds, 6 side-bet types |
| jackpot-unified-simulation.py | research/simulations/ | 10M rounds, 4-tier progressive |

## Protocol

1. Define simulation parameters from game-parameters.json
2. Write Python simulation script (if new)
3. Run simulation:
   ```bash
   cd /home/agent/Claude/Astro.fun
   python3 research/simulations/[script].py
   ```
4. Analyze results:
   - House edge actual vs theoretical
   - Bankroll volatility
   - Hit rates vs expected
   - Risk of ruin
5. Report findings with confidence intervals

## Report Format

```
SIMULATION REPORT — [Type]
══════════════════════════
Rounds: N
Parameters: [key params]

Results:
  House Edge: X.XX% (theoretical: Y.YY%)
  Bankroll Min: Z ETH
  Risk of Ruin: W%

Conclusion: [SAFE | MARGINAL | RISKY]
Recommendation: [action]
```
