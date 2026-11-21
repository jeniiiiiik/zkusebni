# Prusa Connect – documentation

After installation, start the add-on and open **Prusa Connect** from the Home Assistant sidebar. The service listens on TCP `8080` for the web application, API and printer connections.

## Persistent folders

- `/config/config.yaml` – optional Prusa Connect configuration file.
- `/config/config.d` – writable configuration overlay and state.
- `/storage` – uploaded print/storage data.
- `/data` – private persistent app data managed by Home Assistant.
- `/files` – files area.

The add-on maps `/config` to its public app-config directory, `/storage` to Home Assistant `/share`, and `/files` to Home Assistant `/media`. Back up the Home Assistant instance before upgrading or changing these mappings.

## Printer connection

Configure printers to connect to the Home Assistant host IP on TCP port `8080`. mDNS discovery is not guaranteed through the default add-on bridge network; manual connection is available.

## Troubleshooting

- If the add-on fails to build, check the Supervisor log for the exact `FROM` image/tag error. This package uses the upstream `0.1.0-beta.1` release tag rather than the previously failing `0.2.0`/`0.2.1` references.
- If the add-on starts but the UI is unavailable, verify that TCP port `8080` is not occupied by another service.
- Health endpoint: `http://<home-assistant-host>:8080/api/v1/health`.
