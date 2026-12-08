#!/usr/bin/env bash
# Rank 3 — frontend lint/format. Mirrors the GitHub Actions "frontend-lint" job:
#   pnpm install --frozen-lockfile  then  pnpm run lint:ci  (biome)
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=/dev/null
source "$SCRIPT_DIR/setup-node.sh"

echo "--- pnpm install"
pnpm install --frozen-lockfile

echo "--- pnpm run lint:ci"
pnpm run lint:ci
