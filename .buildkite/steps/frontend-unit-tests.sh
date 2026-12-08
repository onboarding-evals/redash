#!/usr/bin/env bash
# Rank 1 (unit tests) + Rank 2 (type-check). Mirrors the GitHub Actions
# "frontend-unit-tests" job's test steps:
#   pnpm run test               -> run-s type-check (tsc --noEmit) + jest
#   pnpm --filter @redash/viz test
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=/dev/null
source "$SCRIPT_DIR/setup-node.sh"

echo "--- pnpm install"
pnpm install --frozen-lockfile

echo "--- pnpm run test (type-check + jest)"
pnpm run test

echo "--- pnpm --filter @redash/viz test"
pnpm --filter @redash/viz test
