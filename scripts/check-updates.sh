#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

git fetch --all --prune
git submodule foreach --recursive 'git fetch --all --prune'

echo "Fetch complete. Pinned commits are unchanged:"
git submodule status
