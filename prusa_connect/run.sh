#!/bin/sh
set -eu

# The upstream image runs Prusa Connect as UID/GID 10001.
# Keep the same persistent paths as 1.0.5/1.0.6; do not recursively chown data.
for dir in /config /config/config.d /storage /data /files /tmp; do
    mkdir -p "$dir"
    chown 10001:10001 "$dir"
done

# Seed the WebRTC settings only when no operator config exists.
# The explicit --config argument below makes these settings active.
if [ ! -f /config/config.yaml ]; then
    cat > /config/config.yaml <<'EOF'
core:
  webrtc:
    udp_port: 8189
    addresses:
      - 192.168.0.100
EOF
    chmod 0644 /config/config.yaml
    chown 10001:10001 /config/config.yaml
fi

# The upstream CLI syntax is: /prusa_connect core [flags].
# The -addr flag belongs AFTER the "core" subcommand.
setpriv --reuid=10001 --regid=10001 --clear-groups \
    /prusa_connect "$@" --config /config/config.yaml -addr 127.0.0.1:8081 &
backend_pid=$!

# nginx.conf sets daemon off. Run both services under this wrapper so a
# backend crash cannot leave a healthy-looking proxy serving 502 responses.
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
