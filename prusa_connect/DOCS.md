# Prusa Connect – documentation

After installation, start the add-on and open **Prusa Connect** from the Home Assistant sidebar. The add-on exposes TCP `8080` through a reverse proxy. Set the host-side port in the Home Assistant Network settings; direct access uses that selected port. Home Assistant Ingress uses the internal port `8080`. The Prusa Connect backend listens privately on `8081`.

## Persistent folders

- `/config/config.yaml` – optional Prusa Connect configuration file.
- `/config/config.d` – writable configuration overlay and state.
- `/storage` – uploaded print/storage data.
- `/data` – private persistent app data managed by Home Assistant.
- `/files` – files area.

The add-on maps `/config` to its public app-config directory, `/storage` to Home Assistant `/share`, and `/files` to Home Assistant `/media`. Back up the Home Assistant instance before upgrading or changing these mappings.

## Printer connection

Configure printers to connect to the Home Assistant host IP on the host-side port selected in the add-on Network settings. mDNS discovery is not guaranteed through the default add-on bridge network; manual connection is available.

## Troubleshooting

- If the add-on fails to build, check the Supervisor log for the exact `FROM` image/tag error. This package uses the upstream `0.1.0-beta.1` release tag rather than the previously failing `0.2.0`/`0.2.1` references.
- If the add-on starts but the UI is unavailable, verify that the selected host-side port is not occupied by another service.
- Health endpoint: `http://<home-assistant-host>:8080/api/v1/health`.

## Ingress compatibility

Nginx sits in front of the Prusa Connect server. It preserves root-relative paths for direct access and prefixes the bundled frontend asset and API URLs with the Home Assistant `X-Ingress-Path` when the request comes through Ingress.
