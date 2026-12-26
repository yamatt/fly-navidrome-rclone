#!/bin/bash
set -euo pipefail

libraries_ready() {
    [[ -d /mnt/media/Music && -d /mnt/ftp/MP3 ]]
}

elapsed=0

until libraries_ready; do
    if (( elapsed % 30 == 0 )); then
        echo "Waiting for library directories /mnt/media/Music and /mnt/ftp/MP3."
    fi

    sleep 1
    ((elapsed += 1))
done

exec /opt/navidrome
