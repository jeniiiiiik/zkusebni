# Prusa Connect for Home Assistant

Home Assistant OS add-on wrapper for the official Prusa Connect server.

## Supported architectures

- `aarch64` (64-bit ARM, including Raspberry Pi 4/5 with 64-bit Home Assistant OS)
- `amd64`

The add-on uses the official Prusa Connect container image as its base. The upstream image is pinned to `0.2.1` in `prusa_connect/Dockerfile`.

## Install

1. Create a new public GitHub repository and upload the contents of this folder.
2. In Home Assistant, open **Settings → Add-ons → Add-on store**.
3. Open the three-dot menu → **Repositories**.
4. Add the URL of your GitHub repository.
5. Find **Prusa Connect**, install it, and start it.
6. Open the add-on's **Web UI** or browse to `http://HOME_ASSISTANT_IP:8080`.

On first start, Prusa Connect displays its setup wizard. Complete the wizard and choose local storage under `/data/storage` if the wizard asks for a storage directory.

## Connect a printer

In Prusa Connect, use **Add a printer** to download the connection settings file. Copy it to the root of a USB drive, then on the printer open **Settings → Network → Prusa Connect → Load Settings**. Complete the pairing in the web UI.

## Persistent data

- `/config` — add-on-specific configuration and Prusa Connect's writable configuration overlay.
- `/data` — Home Assistant's persistent add-on data directory. Configure Prusa Connect's local file storage as `/data/storage` in its first-run wizard/settings.

The add-on startup script fixes ownership of the writable directories before dropping privileges to the upstream image's `prusa` user (UID/GID 10001).

## Network

TCP port `8080` is published on the Home Assistant host. It serves the web app, API, event stream and printer connection endpoint.

The add-on uses normal port mapping rather than host networking. This supports printer connections to the Home Assistant host IP and avoids exposing the add-on to the host network unnecessarily. Prusa Connect's optional nearby-printer discovery via mDNS may require host networking and is not enabled by this initial package.

## Updating Prusa Connect

The upstream image version is pinned in `Dockerfile`. To update, change the `FROM ghcr.io/prusa3d/prusa-connect:<version>` line to a tested upstream release and increment the add-on's `version` in `prusa_connect/config.yaml`.

Prusa Connect is currently in public beta. Back up the add-on data before updating.

## Important

This is a community packaging wrapper, not an official Prusa or Home Assistant add-on. Prusa Connect's own configuration and behavior are maintained by Prusa.


## Sidebar icon and port setting

Version 1.0.1 includes an add-on icon and a Home Assistant sidebar entry (`Prusa Connect`) using Home Assistant ingress. The ingress panel forwards to the Prusa Connect service on container port 8080.

To change the externally published port, open the add-on's **Configuration → Network** section and edit the host port next to `8080/tcp` (for example, set it to `8090`). The container-side port remains 8080; only the host-side port changes. If you set it to 8090, use `http://HOME_ASSISTANT_IP:8090` for direct LAN access. The sidebar entry uses Home Assistant ingress and does not need the host port.


The add-on icon (`prusa_connect/icon.png`) uses the glyph supplied by the user. The sidebar uses the closest built-in Material Design icon (`mdi:download`).
