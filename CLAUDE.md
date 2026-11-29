# Context for Claude Code

## Who and what
Mariam Husain (JHU, BME + CS), SMARTS lab, working with Juan Antonio Barragan (mentor) and
Valerie Liang (teammate). Project: SAINT surgical navigation. Paper goal: use stereo surgical
microscope point clouds to correct the digital twin's drilling error. Baseline is open loop
(optical tracker only), Dice 0.86 over 8 drilling sessions. Target MICCAI (deadline Feb 25).
All non-lab work (sim, code, writing) done by Jan 20. Full plan: docs/project_plan.md.

## Machines
- Host: MacBook Pro M3 Max (Apple silicon). ROS 2 is NOT built on macOS.
- Simulator runs in an Ubuntu 24.04 arm64 VMware Fusion VM (ROS 2 Jazzy). See mac/README.md.
- The Mac folder `~/Desktop/smarts lab` is shared into the VM as `/mnt/hgfs/smarts_lab`.
- Build output and Python venv live in the VM at `~/saint_build` (not on the share).
- Valerie runs the same stack on Windows WSL2 (Ubuntu 24.04, Jazzy); saint_demo.sh works there.

## Folder layout (all siblings in the lab folder)
- `computer-assisted-surgery/` this repo, Mariam's code. Put new code here.
- `ros_ws/src/ambf/` AMBF simulator (branch ambf-3.0). Read-only reference.
- `ros_ws/src/saint/volumetric_drilling_saint/` Juan's SAINT scene + drilling plugin. Read-only.
  Key configs: ADF/, launch.yaml, resources/ros2_test_assets/, scripts/tmux/saint_demo.sh
- `ros_ws/src/saint/ambf_registration_plugin/`, `ambf_tf_plugin/` AMBF plugins. Read-only.
- `OpencvCameraCalibration/` Juan's stereo calibration repo. Read-only.
- `python_tools/` nrrd_to_adf, Saint-analysis-utils, saint_phantoms. Read-only.
- `external/FoundationStereo/` NVIDIA stereo depth model.
Don't edit the read-only repos. If a change there is needed, propose it and ask first.
Repo versions are listed in deps/*.repos; exact commits in deps/ros.lock.repos.

## Commands (run inside the VM / WSL / Linux)
- Setup once: `bash scripts/install_deps.sh && bash scripts/fetch_repos.sh`
- Build: `bash scripts/build.sh` (or `bash scripts/build.sh ambf`)
- Load env: `source scripts/env.sh` (sets $SAINT_DIR)
- Demo: `bash scripts/run_demo.sh`

## Data
`C2/data/` = sample stereo calibration images (left_XXXX.png / right_XXXX.png), not in git.

## Git rules (strict)
- Never run `git push`, open/merge/comment on a PR, create releases, or change GitHub settings.
  Instead, give Mariam short step-by-step commands to do it herself.
- Commits are fine only when she asks. Never add Co-Authored-By, "Generated with Claude Code",
  session links or any Claude attribution to commits, PRs or files.

## Style
Direct, concise writing. Avoid heavy em-dash use. No LaTeX in chat; write equations in plain text.
