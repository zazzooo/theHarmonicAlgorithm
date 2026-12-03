#!/usr/bin/env bash
# Installa GHC 9.10.3 + Stack con ghcup e compila la libreria. Niente audio, niente HLS.
set -euo pipefail

sudo apt-get update
sudo apt-get install -y --no-install-recommends \
  build-essential curl libffi-dev libgmp-dev libncurses-dev zlib1g-dev pkg-config

export BOOTSTRAP_HASKELL_NONINTERACTIVE=1
export BOOTSTRAP_HASKELL_GHC_VERSION=9.10.3
export BOOTSTRAP_HASKELL_INSTALL_STACK=1
export BOOTSTRAP_HASKELL_INSTALL_NO_HLS=1
export BOOTSTRAP_HASKELL_ADJUST_BASHRC=1
curl --proto '=https' --tlsv1.2 -sSf https://get-ghcup.haskell.org | sh

# shellcheck disable=SC1091
. "$HOME/.ghcup/env"
# Rende ghc/stack disponibili in ogni nuovo terminale.
grep -q '.ghcup/env' "$HOME/.bashrc" 2>/dev/null \
  || echo '[ -f "$HOME/.ghcup/env" ] && . "$HOME/.ghcup/env"' >> "$HOME/.bashrc"
ghcup set ghc 9.10.3
ghc --version

# stack.yaml usa system-ghc: true, quindi Stack usa la GHC appena installata.
stack build

# Libera spazio: cache di ghcup, documentazione e librerie di profiling.
ghcup gc --cache --tmpdirs --profiling-libs --share-dir || true

echo
echo "Pronto. Prova:  stack ghci theHarmonicAlgorithm:lib"
echo "Database compositori (una volta sola):  bash .devcontainer/setup-neo4j.sh"
