FROM docker.io/prusaresearch/prusa-connect:0.2.1

USER root

# The upstream image is Debian slim and runs the server as UID/GID 10001.
# util-linux provides setpriv so the wrapper can prepare HA-mounted folders
# and then return to the unprivileged upstream runtime user.
RUN apt-get update \
    && apt-get install -y --no-install-recommends util-linux \
    && rm -rf /var/lib/apt/lists/*

COPY run.sh /run.sh
RUN chmod 0755 /run.sh

ENTRYPOINT ["/run.sh"]
CMD ["core"]
