#!/usr/bin/env bash
# Generate gas report for Astro.fun contracts
set -euo pipefail

PROJECT_ROOT="${1:-/home/agent/Claude/Astro.fun/bustabit}"
cd "$PROJECT_ROOT/packages/contracts"

echo "Gas Report — Astro.fun Contracts"
echo "════════════════════════════════"
forge test --gas-report 2>&1
