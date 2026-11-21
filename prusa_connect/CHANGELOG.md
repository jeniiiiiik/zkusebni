# Changelog

## 1.0.5
- Replace unresolvable upstream image tags 0.2.0/0.2.1 with the published `0.1.0-beta.1` release tag listed by upstream.
- Use modern Home Assistant `app_config` mapping and persistent storage mappings.
- Prepare all writable mount roots for upstream UID/GID 10001 without recursively chowning large storage trees.
- Enable Ingress request streaming for larger uploads.

## 1.0.4
- Previous Docker Hub image reference; did not resolve in the supplied Supervisor log.
