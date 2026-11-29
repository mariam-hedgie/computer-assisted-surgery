#!/usr/bin/env bash
# Juan's demo: voxel phantom + drill replaying recorded Atracsys motion.
# Opens tmux with two panes. Press Enter in the LEFT pane (AMBF) first, then the right.
set -euo pipefail
source "$(dirname "$0")/config.sh"
cd "$SRC_WS/src/saint/volumetric_drilling_saint"
bash scripts/tmux/saint_demo.sh "$BUILD_DIR/install/setup.bash"
