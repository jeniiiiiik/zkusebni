## 2.0.8
- Tighten Home Assistant Ingress URL rewriting to root-relative asset/API URL literals and CSS `url(...)` references.
- Resolve the ingress prefix from `X-Ingress-Path`, with `X-Forwarded-Prefix` as a fallback.
- Avoid rewriting URL fragments inside already-prefixed paths and unrelated response text.
- Preserve direct local access and leave all existing ports, camera settings, upstream image, and persistent paths unchanged.

## 2.0.7
- Fix the remaining Home Assistant Ingress font URL observed in browser diagnostics: rewrite root-relative `/fonts` requests (including the Inter variable font) to the active Ingress prefix.
- Preserve the existing `/assets`, `/img`, `/api`, and documentation rewrites.
- Keep direct local access, port 8080, Buddy3D HTTPS port 9443, upstream image, and persistent data paths unchanged.

# Changelog

## 2.0.6
- Fix Home Assistant Ingress handling for the Prusa Connect landing dashboard by extending root-relative URL rewriting to printer images and additional frontend resources.
- Broaden rewriting of `/assets`, `/img`, and `/api` paths so both directory and trailing-slash URL forms are covered.
- Preserve direct local access when `X-Ingress-Path` is absent.
- Keep the upstream Prusa Connect image, port 8080, Buddy3D camera port 9443, and persistent data paths unchanged.

## 2.0.0
- Update the bundled upstream Prusa Connect container image from 0.1.0-beta.2 to 0.1.0-beta.3.
- Preserve the Home Assistant add-on slug, Ingress proxy, port mapping, architectures and persistent mount paths.
- Document the beta.3 database migration compatibility warning: take a full Home Assistant backup before upgrading and restore it for rollback to an older server version.


## 1.0.9
- Include `text/html` in Nginx sub_filter response types so the initial HTML document rewrites absolute `/assets/` and `/api/` paths for Home Assistant Ingress.
- Keep direct access unchanged when `X-Ingress-Path` is absent.
- Fix the 1.0.8 omission confirmed by browser Network logs: HTML asset URLs were not rewritten.

## 1.0.8
- Fix Ingress API requests by rewriting every root-relative `/api/` path in frontend responses, not only quoted path literals.
- Rewrite root-relative `/assets/` paths the same way and include HTML responses in the rewrite filter.
- Keep direct access unchanged when `X-Ingress-Path` is absent.

## 1.0.7
- Fix Nginx startup by declaring daemon mode only in nginx.conf.
- Fix upstream CLI invocation: pass `core` before its `-addr` flag.
- Keep the backend private on 127.0.0.1:8081 and Nginx on internal port 8080.
- Keep the configurable host-side port mapping and the existing persistent paths.
- Prefix absolute frontend asset and API URLs only when Home Assistant Ingress supplies X-Ingress-Path.

## 1.0.6
- Experimental Nginx reverse proxy; startup errors fixed in 1.0.7.

## 1.0.5
- Use the Prusa Connect 0.1.0-beta.1 image.
- Prepare persistent writable directories for UID/GID 10001.

## 1.0.10
- Broaden response rewriting to every MIME type so embedded frontend entry documents and bundles with non-standard content types receive the Home Assistant Ingress prefix.
- Forward both X-Ingress-Path and X-Forwarded-Prefix to the upstream server.
- Keep the known-working Prusa Connect 0.1.0-beta.1 image and existing persistent mount paths; direct access remains unprefixed when no Ingress header is present.


## 1.0.10 (upstream update)
- Keep the Home Assistant add-on version at 1.0.10.
- Update the bundled upstream Prusa Connect container image from 0.1.0-beta.1 to 0.1.0-beta.2.
- Preserve the existing Home Assistant add-on slug, port mapping, Ingress proxy, and persistent mount paths.
- Prusa Connect beta.2 includes upstream data/configuration changes; back up Home Assistant before first start so the upstream migration can be rolled back if needed.
