#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

echo "Framework root: $(git rev-parse --show-toplevel)"
echo "Branch:         $(git rev-parse --abbrev-ref HEAD)"
echo "HEAD:           $(git rev-parse --short HEAD)"
echo
echo "Pinned submodules:"
git submodule status
echo
printf '%-28s %-20s %s\n' "COMPONENT" "BRANCH" "DIRTY_FILES"
git submodule foreach --quiet \
  'printf "%-28s %-20s %s\n" "$name" "$(git rev-parse --abbrev-ref HEAD)" "$(git status --porcelain | wc -l)"'
