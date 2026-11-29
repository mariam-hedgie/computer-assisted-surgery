# MICCAI plan: microscope point clouds to correct digital-twin drilling

**Question.** The digital twin removes voxels as the tracked drill moves. Open loop (optical
tracker only) it matches the post-op scan with Dice 0.86 over 8 sessions. Can stereo
microscope point clouds correct the twin and raise that score?

**Deadlines.** MICCAI paper deadline Feb 25 (per Juan; IROS early March as backup).
All work that doesn't need the physical setup done by **Jan 20**.

## Simulation (no lab needed)
1. Run AMBF + SAINT demo (`scripts/run_demo.sh`).
2. Two scenes: correct phantom, and one with injected registration/calibration error (ADF/YAML configs).
3. Two pinhole cameras matching the microscope calibration, looking down at the phantom.
4. Render depth, back-project to point clouds.
5. Correction algorithm: align observed surface to the twin's predicted surface, update the twin.
6. Evaluate: Dice of removed voxels vs. the error-free twin.

## Real data (prep now, test in lab in spring)
- Stereo calibration of the microscope on `C2/` with OpencvCameraCalibration.
- Point clouds from calibrated pairs: SGBM baseline vs. FoundationStereo.

## Need from Juan
- Recorded trajectories + post-drill segmentations for the 8 sessions
- Microscope calibration to use for the sim cameras
- Dice evaluation script

## Open problems he flagged
1. Reliable 6D drill pose tracking from the microscope view
2. Intraoperative refinement of registration to the digital twin (this paper)
