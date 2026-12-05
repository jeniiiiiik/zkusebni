# Prusa Connect – Home Assistant add-on

This package uses Home Assistant add-on version **2.0.0** and upstream Prusa Connect image **0.1.0-beta.3**.

The add-on exposes two internal TCP ports. The existing web UI/API listener remains on internal port 8080 and keeps its independently configurable host-side port (`8080/tcp`). A second listener on internal port 9443 is dedicated to camera connections and has its own independently configurable host-side port (`9443/tcp`). Home Assistant Ingress continues to target internal port 8080.

Nginx listens on 8080 inside the container and proxies to the Prusa Connect backend on 127.0.0.1:8081. The backend uses the upstream `core -addr 127.0.0.1:8081` command syntax. Ingress requests carry `X-Ingress-Path`; Nginx prefixes absolute frontend asset/API URLs only for those requests. Direct access has no ingress prefix and retains root-relative URLs.

## Persistent folders

- `/config` – Home Assistant app configuration, including Prusa Connect state in `/config/config.d`.
- `/storage` – Home Assistant `/share` mount.
- `/files` – Home Assistant `/media` mount.
- `/data` – available writable app data path.
- `/tmp` – temporary memory-backed storage.

Back up Home Assistant before upgrades. Do not remove the app data directory when troubleshooting.

## Printer connection

Use the host-side port selected for `8080/tcp` for the Prusa Connect web UI/API. Configure the camera to connect to the Home Assistant host IP and the separately selected host-side port for `9443/tcp`. mDNS discovery is not guaranteed through the default app bridge network; manual connection is available.


## Upstream beta.3 upgrade note

Beta.3 may migrate the database in a way that makes it unreadable by older server versions. Back up Home Assistant before upgrading. If you need to roll back, restore the complete backup made before the upgrade; changing the container image back is not sufficient. Keep the existing add-on data directory during a normal update.
