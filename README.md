# Prusa Connect – Home Assistant add-on repository

Repository for the Prusa Connect add-on. Add-on version: **2.0.31**; bundled upstream Prusa Connect version: **0.1.0-beta.4**. The add-on is intended for Home Assistant OS on `aarch64` and `amd64`.

## Installation

1. In Home Assistant open **Settings → Apps → App Store → ⋮ → Repositories**.
2. Add `https://github.com/jeniiiiiik/zkusebni`.
3. Install **Prusa Connect** from this repository.
4. Start it and open its sidebar panel (Ingress) or visit the host-side port you selected in the add-on Network settings.

## Data locations

- `/config`: public app configuration and Prusa Connect configuration overlay (`config.d`).
- `/storage`: uploaded print/storage files; backed by Home Assistant `/share`.
- `/files`: file area; backed by Home Assistant `/media`.
- `/data`: private persistent Home Assistant app data.
- `/tmp`: temporary memory-backed storage.

The upstream Prusa Connect process runs as UID/GID `10001`. The startup wrapper prepares the mount-point ownership and then drops privileges to that user.

## Network discovery

The web interface/API and printer listener use internal TCP port 8080. Nginx rewrites root-relative frontend API and asset URLs in HTML, JavaScript, and CSS using Home Assistant’s `X-Ingress-Path` header for Ingress access; with direct access, paths remain rooted at `/`. Choose the external host-side port in the add-on Network settings; both direct access and Home Assistant Ingress remain available. Automatic mDNS discovery across Docker networking may require host networking; this add-on does not enable host networking by default. Printers can be configured manually to connect to the Home Assistant host address and the selected host-side port.

## Upgrade notes

Back up Home Assistant before upgrading Prusa Connect. The upstream beta releases can migrate the server database in ways that prevent older server versions from opening it. If rollback is needed, restore the full backup taken before the upgrade; do not rely on downgrading the container image alone.

## Upstream

Prusa Connect: https://github.com/prusa3d/prusa-connect
