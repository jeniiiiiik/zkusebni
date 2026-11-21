# Prusa Connect

## First start

Start the add-on and open its Web UI. The Prusa Connect first-run wizard should appear. Complete the account and authentication setup.

If the wizard asks for a local file storage directory, use:

`/data/storage`

## Access

- Web UI: `http://<Home Assistant IP>:8080`
- Health endpoint: `http://<Home Assistant IP>:8080/api/v1/health`
- API reference: `http://<Home Assistant IP>:8080/docs`

## Troubleshooting

### Add-on starts but the web page is unavailable

Check that TCP port 8080 is not already used by another service. Review the add-on log and confirm the add-on is running.

### Printer cannot connect

Use the Home Assistant host's LAN IP address, not `localhost`, in the printer connection settings. Ensure TCP port 8080 is allowed by the LAN firewall.

### Permission errors

The startup wrapper changes ownership of `/config`, `/data/storage`, `/data` and `/tmp` to UID/GID 10001 before starting Prusa Connect. If the add-on log shows a `setpriv` error, confirm that the image build completed and that `util-linux` was installed.

## Data backup

Back up the Home Assistant add-on configuration and the shared folder used for `/data/storage` before updating or removing the add-on.


## Sidebar and port

The add-on registers a `Prusa Connect` item in the Home Assistant sidebar through ingress. The icon is supplied as `icon.png`.

To change the LAN port, use the add-on **Configuration → Network** section and change the host-side mapping for `8080/tcp`. Keep the container port at 8080.
