FROM ghcr.io/federicoponzi/horust:0.1.14 as horust
FROM rclone/rclone:1.76.1 as rclone

FROM ghcr.io/navidrome/navidrome:0.66.0 as navidrome

FROM ubuntu:26.04

COPY --from=horust /sbin/horust /opt/horust
COPY ./services /etc/services

COPY --from=rclone /usr/local/bin/rclone /opt/rclone

RUN sed -i 's/Components: main/Components: main universe/' /etc/apt/sources.list.d/ubuntu.sources && \
    apt-get update --yes && \
    apt-get install --no-install-recommends --no-install-suggests --yes \
    fuse3=3.18.2-1 \
    ca-certificates=20260223 \
    ffmpeg=7:8.0.1-3ubuntu2 \
    musl=1.2.5-3build1 && \
    ln -s /usr/lib/x86_64-linux-gnu/libc.musl-x86_64.so.1 /lib/libc.musl-x86_64.so.1 && \
    apt-get clean autoclean --yes && \
    apt-get autoremove --yes && \
    rm -rf /var/cache/apt/archives* /var/lib/apt/lists/* && \
    mkdir -p /data /music

COPY --from=navidrome /app/navidrome /opt/navidrome

COPY ./scripts/rclone-mount.sh /opt/rclone-mount.sh
COPY ./scripts/start-navidrome.sh /opt/start-navidrome.sh


ENTRYPOINT ["/opt/horust", "--services-path", "/etc/services"]
