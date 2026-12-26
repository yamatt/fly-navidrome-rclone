#!/bin/bash
set -euo pipefail

mounts_ready() {
    grep -Fq " /mnt/media " /proc/mounts &&
        grep -Fq " /mnt/ftp " /proc/mounts
}

elapsed=0

until mounts_ready; do
    if (( elapsed % 30 == 0 )); then
        echo "Waiting for rclone mounts /mnt/media and /mnt/ftp."
    fi

    sleep 1
    ((elapsed += 1))
done

exec /opt/navidrome
