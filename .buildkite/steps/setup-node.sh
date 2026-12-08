#!/usr/bin/env bash
# Install the Node version pinned in .nvmrc (v24) and the pnpm version pinned in
# package.json's packageManager field, into the user's home dir. No root needed.
# Source this script so the exported PATH/env persist in the calling shell.
set -euo pipefail

export FNM_DIR="$HOME/.fnm"
if [ ! -x "$FNM_DIR/fnm" ]; then
  echo "--- Installing fnm (Node version manager)"
  curl -fsSL https://fnm.vercel.app/install | bash -s -- --install-dir "$FNM_DIR" --skip-shell
fi
export PATH="$FNM_DIR:$PATH"
eval "$(fnm env --shell bash)"

echo "--- Installing Node (version from .nvmrc)"
fnm install
fnm use

echo "--- Enabling pnpm via corepack (version from package.json packageManager)"
export COREPACK_ENABLE_DOWNLOAD_PROMPT=0
corepack enable
corepack prepare --activate

echo "node: $(node --version)"
echo "pnpm: $(pnpm --version)"
