# Prusa Connect upstream release image (multi-arch: linux/arm64 and linux/amd64).
# Keep this tag aligned with the verified upstream release; do not guess 0.2.x tags.
FROM ghcr.io/prusa3d/prusa-connect:0.1.0-beta.1

USER root

# The upstream image runs as UID/GID 10001. HA bind mounts may be root-owned,
# so prepare the writable mount points before dropping privileges.
RUN apt-get update \
    && apt-get install -y --no-install-recommends util-linux \
    && rm -rf /var/lib/apt/lists/*

COPY run.sh /run.sh
RUN chmod 0755 /run.sh

ENTRYPOINT ["/run.sh"]
CMD ["core"]
