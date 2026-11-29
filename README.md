# computer-assisted-surgery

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
bash scripts/build.sh ambf    # AMBF alone first (quicker to debug)
bash scripts/build.sh         # then everything
```

**6. Run Juan's demo** (voxel phantom + drill replaying recorded motion)
```bash
bash scripts/run_demo.sh
```
Press Enter in the left pane (AMBF) first, then the right pane. `Ctrl+b` then arrows switches panes; `Ctrl+b d` leaves.

## Coding with Claude Code
Run Claude Code where the simulator runs (the VM, WSL or Linux), from this folder.
It reads `CLAUDE.md` (project context) and `.claude/settings.json` (asks before push/commit/PR,
no Claude attribution, access to the sibling repos) automatically.

## Daily use
```bash
source scripts/env.sh          # loads ROS, the build and the venv
cd "$SAINT_DIR"                # Juan's scene repo
```

## Data
Raw data stays out of git. `C2/` holds the sample stereo calibration set
(`microscope_d7_c2.zip` from Juan, left/right PNG pairs). Get it from Juan or the lab drive.

## How external code is referenced
- `deps/ros.repos` and `deps/tools.repos` list each repo and branch. `fetch_repos.sh` clones them
  with `vcs` (the standard ROS tool), so this repo stays small.
- `deps/ros.lock.repos` pins exact commits. Run `bash scripts/freeze_repos.sh` when you get results
  and commit the lock file; `bash scripts/fetch_repos.sh --lock` reproduces that exact setup.
- To use their code from yours: C++/ROS packages and Python modules are available after
  `source scripts/env.sh`. In docs or comments, link a GitHub permalink at the pinned commit.
