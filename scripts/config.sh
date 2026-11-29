# Shared paths. Override any of these by exporting them before running a script.
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# Folder that holds this repo and the cloned deps (ros_ws/, python_tools/, external/).
LAB_DIR="${LAB_DIR:-$(dirname "$REPO_DIR")}"
SRC_WS="${SRC_WS:-$LAB_DIR/ros_ws}"
# Build output always lives on the Linux disk (fast, and keeps shared folders clean).
BUILD_DIR="${BUILD_DIR:-$HOME/saint_build}"
ROS_DISTRO="${ROS_DISTRO:-jazzy}"
