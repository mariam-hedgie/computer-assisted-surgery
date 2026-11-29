#!/usr/bin/env bash
# Record the exact commits currently checked out, so results can be reproduced.
set -euo pipefail
source "$(dirname "$0")/config.sh"
{ echo "# Exact commits, frozen $(date +%F)"; vcs export --exact "$SRC_WS/src"; } > "$REPO_DIR/deps/ros.lock.repos"
echo "Wrote deps/ros.lock.repos. Commit it with your results."
