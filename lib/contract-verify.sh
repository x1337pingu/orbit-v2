#!/usr/bin/env bash
# Quick contract verification
set -euo pipefail

PROJECT_ROOT="${1:-/home/agent/Claude/Astro.fun/bustabit}"
CONTRACTS="$PROJECT_ROOT/packages/contracts"

echo "Contract Verification"
echo "═══════════════════"

cd "$CONTRACTS"
echo "[1/3] Building..."
forge build 2>&1 | tail -3

echo "[2/3] Testing..."
forge test --summary 2>&1 | tail -10

echo "[3/3] Done."
