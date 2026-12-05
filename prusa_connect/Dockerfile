# Prusa Connect upstream image; keep the known-working base release.
FROM ghcr.io/prusa3d/prusa-connect:0.1.0-beta.3

USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends util-linux nginx-light \
    && rm -rf /var/lib/apt/lists/* \
    && rm -f /etc/nginx/sites-enabled/default

COPY nginx.conf /etc/nginx/nginx.conf
RUN mkdir -p /etc/nginx/certs
COPY camera-server.crt /etc/nginx/certs/camera-server.crt
COPY camera-server.key /etc/nginx/certs/camera-server.key
RUN chmod 0644 /etc/nginx/certs/camera-server.crt && chmod 0600 /etc/nginx/certs/camera-server.key
COPY run.sh /run.sh
RUN chmod 0755 /run.sh

EXPOSE 8080 9443
ENTRYPOINT ["/run.sh"]
CMD ["core"]
