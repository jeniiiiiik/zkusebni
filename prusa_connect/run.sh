#!/bin/sh
set -eu

for dir in /config /config/config.d /storage /data /files /tmp; do
    mkdir -p "$dir"
    chown 10001:10001 "$dir"
done

setpriv --reuid=10001 --regid=10001 --clear-groups \
    /prusa_connect "$@" -addr 127.0.0.1:8081 &
backend_pid=$!

nginx &
nginx_pid=$!

cleanup() {
    kill "$backend_pid" "$nginx_pid" 2>/dev/null || true
    wait "$backend_pid" 2>/dev/null || true
    wait "$nginx_pid" 2>/dev/null || true
}
trap cleanup TERM INT EXIT

while kill -0 "$backend_pid" 2>/dev/null && kill -0 "$nginx_pid" 2>/dev/null; do
    sleep 2
done

cleanup
trap - TERM INT EXIT
exit 1
