# Load ROS, the built workspace and the venv into the current shell:
#   source scripts/env.sh
_HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$_HERE/config.sh"
source "/opt/ros/$ROS_DISTRO/setup.bash"
[[ -f "$BUILD_DIR/install/setup.bash" ]] && source "$BUILD_DIR/install/setup.bash"
[[ -f "$BUILD_DIR/venv/bin/activate" ]] && source "$BUILD_DIR/venv/bin/activate"
export SAINT_DIR="$SRC_WS/src/saint/volumetric_drilling_saint"
