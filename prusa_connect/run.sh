#!/bin/sh
set -eu

# Prusa Connect runs as UID/GID 10001. Only adjust the mount roots here;
# recursive chown of /storage could be very slow when print files accumulate.
for dir in /config /config/config.d /storage /data /files /tmp; do
    mkdir -p "$dir"
    chown 10001:10001 "$dir"
done

exec setpriv --reuid=10001 --regid=10001 --clear-groups /prusa_connect "$@"
