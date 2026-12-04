# Prusa Connect – Home Assistant add-on

This package keeps the Home Assistant add-on version at **1.0.10** and updates its upstream Prusa Connect image to **0.1.0-beta.2**.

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


## Upstream beta.2 upgrade note

The upstream beta.2 release changes parts of the application configuration and migrates legacy camera resources from configuration files into the database on first start. Back up the Home Assistant app data before upgrading. Keep the existing app data and do not uninstall the add-on or delete its data directory during the update.


## Updating from 1.0.10 / Prusa Connect 0.1.0-beta.2

This add-on release uses the upstream image `ghcr.io/prusa3d/prusa-connect:0.2.1`.
Before updating, create a full Home Assistant backup. Do not uninstall the add-on and do not delete its data directories. Install the updated add-on from the same repository; Home Assistant should replace the container while retaining the existing mapped data.
