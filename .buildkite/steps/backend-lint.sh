#!/usr/bin/env bash
# Rank 3 — backend lint/format. Mirrors the GitHub Actions "backend-lint" job:
#   ruff check .   and   black --check .
# Versions pinned to match CI (ruff 0.16.9, black 23.1.0, per pyproject.toml/ci.yml).
set -euo pipefail

echo "--- Installing uv"
curl -LsSf https://astral.sh/uv/install.sh | sh
export PATH="$HOME/.local/bin:$PATH"
uv --version

echo "--- ruff check ."
uvx ruff@0.16.9 check .

echo "--- black --check ."
uvx black@23.1.0 --check .
