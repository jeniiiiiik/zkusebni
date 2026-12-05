# Prusa Connect – Home Assistant add-on

This package uses Home Assistant add-on version **2.0.6** and upstream Prusa Connect image **0.1.0-beta.3**.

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


## Buddy3D camera HTTPS port

The original HTTP web/API listener remains on internal TCP 8080 and retains
its independently configurable Home Assistant host-port mapping. A separate
HTTPS listener is available on internal TCP 9443 for the Buddy3D camera.
The camera should use `192.168.0.100:9443` and trust the certificate stored
as `self-signed.pem` in its `local_cfg.tar`. The matching server certificate
and private key are included in this personal add-on build. Do not publish
the ZIP or commit the private key to a public repository.


## Home Assistant Ingress dashboard assets

For Ingress requests, Nginx prefixes root-relative frontend resources under `/assets`, printer images under `/img`, API resources under `/api`, and the API documentation paths with the dynamic `X-Ingress-Path`. Direct access remains rooted at `/` when that header is absent.
