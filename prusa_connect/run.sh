#!/bin/sh
set -eu

# Home Assistant mounts add-on directories at runtime. Ensure the upstream
# Prusa user can write its database/config overlay and uploaded print files.
for dir in /config /data /tmp; do
    mkdir -p "$dir"
    chown -R 10001:10001 "$dir"
done

exec setpriv --reuid=10001 --regid=10001 --clear-groups /prusa_connect "$@"
