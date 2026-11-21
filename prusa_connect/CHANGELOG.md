# Changelog

## 1.0.6
- Add an Nginx front proxy to prefix frontend assets and API URLs when Home Assistant Ingress supplies X-Ingress-Path.
- Keep direct access on the user-selected host port; backend remains private on container port 8081.
- Keep the previously working Prusa Connect base image and persistent data paths.

## 1.0.5
- Use the Prusa Connect 0.1.0-beta.1 image.
- Prepare persistent writable directories for UID/GID 10001.
