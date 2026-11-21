#!/bin/sh
set -eu

for dir in /config /config/config.d /storage /data /files /tmp; do
    mkdir -p "$dir"
    chown 10001:10001 "$dir"
done

# Run the Prusa Connect backend on a private container port. Nginx is the
# public listener for both direct access and Home Assistant Ingress.
setpriv --reuid=10001 --regid=10001 --clear-groups /prusa_connect -addr 127.0.0.1:8081 "$@" &
backend_pid=$!

# Stop the backend when Supervisor stops the app.
trap 'kill "$backend_pid" 2>/dev/null || true; wait "$backend_pid" 2>/dev/null || true' TERM INT
nginx -g 'daemon off;' &
nginx_pid=$!

# Exit if either process exits; Supervisor will restart the app.
while kill -0 "$backend_pid" 2>/dev/null && kill -0 "$nginx_pid" 2>/dev/null; do
    sleep 2
done
kill "$backend_pid" "$nginx_pid" 2>/dev/null || true
wait "$backend_pid" 2>/dev/null || true
wait "$nginx_pid" 2>/dev/null || true
exit 1
