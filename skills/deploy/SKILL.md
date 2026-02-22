---
name: deploy
description: "Safe contract deployment workflow — pre-flight audit, test gate, user confirmation."
invocation: user
arguments: $ARGUMENTS
---

# /deploy — Contract Deployment

Safe deployment workflow for Astro.fun smart contracts.

## Usage

```
/deploy testnet     # Deploy to Unichain testnet
/deploy mainnet     # Deploy to Base mainnet (requires extra gates)
```

## Pre-Flight Checks (MUST ALL PASS)

### 1. Audit Gate
```bash
cd packages/contracts
forge build         # 0 compilation errors
forge test -vvv     # ALL tests pass (unit + fuzz + invariant)
forge coverage      # Check coverage
```

### 2. Parameter Verification
- Kelly: maxIndividualProfitBP=200, maxCollectiveProfitBP=250
- houseEdgeDivisor=33
- Access control roles correct
- Event emissions match expected signatures

### 3. Gas Report
```bash
forge test --gas-report
```
Check for unexpectedly high gas costs.

### 4. User Confirmation
**CRITICAL**: Always ask user explicitly:
"Ready to deploy to [network]? This will use gas. Confirm? (y/n)"

## Deployment Steps

1. Run pre-flight checks
2. Execute deployment script
3. Verify deployed contract state
4. Update addresses in `packages/contracts/addresses/`
5. Update ABI exports in `packages/contracts/abi/`
6. Report deployed addresses

## Mainnet Extra Gates

For mainnet deployment, additionally require:
- Full audit report reviewed
- Simulation results verified
- Explicit written confirmation from user
- Previous testnet deployment successful

## NEVER

- Auto-deploy without user confirmation
- Deploy with failing tests
- Deploy to mainnet from automated scripts
