#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

git submodule update --init --recursive
echo "Submodules initialized. Run ./scripts/status.sh to inspect them."
