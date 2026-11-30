#!/usr/bin/env bash
# Clone the external repos next to this repo (skips ones already there).
#   bash scripts/fetch_repos.sh          # clone missing repos on their tracked branch
#   bash scripts/fetch_repos.sh --pull   # also update existing ones to the latest branch
#   bash scripts/fetch_repos.sh --lock   # check out the exact commits in deps/ros.lock.repos
set -euo pipefail
source "$(dirname "$0")/config.sh"
mkdir -p "$SRC_WS/src"
# Shared folders (VM/WSL) are owned by the host user; let git work in them.
git config --global --get-all safe.directory 2>/dev/null | grep -qx '\*' || git config --global --add safe.directory '*'
vcs import --recursive --skip-existing "$LAB_DIR" < "$REPO_DIR/deps/tools.repos"
case "${1:-}" in
  --lock) vcs import --recursive "$SRC_WS/src" < "$REPO_DIR/deps/ros.lock.repos" ;;
  --pull) vcs import --recursive --skip-existing "$SRC_WS/src" < "$REPO_DIR/deps/ros.repos"
          vcs pull "$SRC_WS/src" ;;
  *)      vcs import --recursive --skip-existing "$SRC_WS/src" < "$REPO_DIR/deps/ros.repos" ;;
esac
echo "Repos ready in $SRC_WS/src and $LAB_DIR. Next: bash scripts/build.sh"
