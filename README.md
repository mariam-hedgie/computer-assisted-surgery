# SAINTSight

SMARTS lab work on the SAINT surgical navigation system: microscope calibration, and
using stereo microscope point clouds to correct digital-twin drilling (MICCAI target).
Plan and deadlines: [docs/project_plan.md](docs/project_plan.md). Papers: [papers/references.md](papers/references.md).

## What gets installed

- **ROS 2 Jazzy**: message passing between the tracker, cameras and simulator. Ubuntu 24.04 only.
- **AMBF**: the lab's simulator (CHAI3D + Bullet + OpenGL), scenes defined in YAML.
- **volumetric_drilling (SAINT)**: AMBF plugin that loads the CT phantom as voxels and removes
  them where the drill touches. This is the digital twin.

## Folder layout

External code is cloned **next to** this repo, never inside it:

```
smarts_lab/
├── computer-assisted-surgery/   this repo
├── ros_ws/src/                  AMBF + SAINT (from deps/ros.repos)
├── python_tools/                nrrd_to_adf, Saint-analysis-utils, saint_phantoms
├── external/FoundationStereo/
└── OpencvCameraCalibration/     Juan's calibration repo
~/saint_build/                   build output + Python venv (Linux side)
```

## Setup

**1. Get Ubuntu 24.04**
- Native Linux: nothing to do.
- Windows (confirmed working by Valerie): `wsl --install -d Ubuntu-24.04` in PowerShell, then open Ubuntu. Work in the Linux
  home folder (`~`), not `/mnt/c`. Windows 11 shows the AMBF window automatically.
- Mac: follow [mac/README.md](mac/README.md), then skip to step 3.

**2. Clone** (Linux/WSL)
```bash
mkdir -p ~/smarts_lab && cd ~/smarts_lab
git clone https://github.com/mariam-hedgie/computer-assisted-surgery.git
cd computer-assisted-surgery
```

**3. Install ROS 2 and libraries** (once, asks for your password)
```bash
bash scripts/install_deps.sh
```

**4. Clone the external repos**
```bash
bash scripts/fetch_repos.sh
```

**5. Build**
```bash
bash scripts/build.sh AMBF    # AMBF alone first (quicker to debug)
bash scripts/build.sh         # then everything
```

**6. Run demo** (voxel phantom + drill replaying recorded motion)
```bash
bash scripts/run_demo.sh
```
Press Enter in the left pane (AMBF) first, then the right pane. `Ctrl+b` then arrows switches panes; `Ctrl+b d` leaves.
