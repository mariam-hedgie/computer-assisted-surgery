#!/usr/bin/env bash
# Run INSIDE the Ubuntu VM. Mounts the Mac's shared folders at /mnt/hgfs
# and makes the mount survive reboots.
set -euo pipefail
sudo mkdir -p /mnt/hgfs
grep -q vmhgfs-fuse /etc/fstab || \
  echo ".host:/ /mnt/hgfs fuse.vmhgfs-fuse defaults,allow_other,uid=$(id -u),gid=$(id -g),nofail 0 0" | sudo tee -a /etc/fstab
mountpoint -q /mnt/hgfs || sudo mount -a
ls /mnt/hgfs
