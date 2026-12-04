# Prusa Connect – Home Assistant add-on

This package uses Home Assistant add-on version **2.0.1** and upstream Prusa Connect image **0.1.0-beta.3**.

The add-on exposes internal TCP port 8080. In Home Assistant's Network settings, choose any available host-side port for `8080/tcp`; direct access is `http://<Home-Assistant-IP>:<chosen-host-port>`. Home Assistant Ingress also targets internal port 8080 and is available from the sidebar.

Nginx listens on 8080 inside the container and proxies to the Prusa Connect backend on 127.0.0.1:8081. The backend uses the upstream `core -addr 127.0.0.1:8081` command syntax. Ingress requests carry `X-Ingress-Path`; Nginx prefixes absolute frontend asset/API URLs only for those requests. Direct access has no ingress prefix and retains root-relative URLs.

## Persistent folders

- `/config` – Home Assistant app configuration, including Prusa Connect state in `/config/config.d`.
- `/storage` – Home Assistant `/share` mount.
- `/files` – Home Assistant `/media` mount.
- `/data` – available writable app data path.
- `/tmp` – temporary memory-backed storage.

Back up Home Assistant before upgrades. Do not remove the app data directory when troubleshooting.

## Printer connection

Configure printers to connect to the Home Assistant host IP and the host-side port selected for `8080/tcp`. mDNS discovery is not guaranteed through the default app bridge network; manual connection is available.


## Upstream beta.3 upgrade note

Beta.3 may migrate the database in a way that makes it unreadable by older server versions. Back up Home Assistant before upgrading. If you need to roll back, restore the complete backup made before the upgrade; changing the container image back is not sufficient. Keep the existing add-on data directory during a normal update.


## Buddy3D / RTSP live view (2.0.1)

This add-on builds the Prusa Connect server from upstream camera fix PR #161, pinned to commit `92b798b3869441b91dcb3520f40c29ded4e3bbf3`. The build includes the fixed WebRTC relay candidate advertisement and RTSP interleaved-packet tolerance.

The add-on publishes UDP `8189` and advertises `192.168.0.100` to browsers. Ensure UDP 8189 is allowed from the viewing clients to the Home Assistant host. TCP 8080 and Ingress remain unchanged. The RTSP URL remains the camera's local URL, for example `rtsp://192.168.0.57/live`.

If `/config/config.yaml` already exists, the startup script preserves it. Merge the following keys into its existing `core` section, then restart the add-on:

```yaml
core:
  webrtc:
    udp_port: 8189
    addresses:
      - 192.168.0.100
```

Back up Home Assistant before upgrading. The custom binary is built from an unmerged upstream pull request; test the image on your hardware before relying on it in production.
