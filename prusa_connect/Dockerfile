# Build Prusa Connect from the upstream camera-container fix (#161).
# Pinned to the PR head commit so the build is reproducible.
ARG UPSTREAM_COMMIT=92b798b3869441b91dcb3520f40c29ded4e3bbf3

FROM node:24-alpine AS app-builder
RUN apk add --no-cache git
ENV PNPM_HOME=/pnpm
ENV PATH="${PNPM_HOME}:${PATH}"
ENV HUSKY=0 CI=true
RUN corepack enable
WORKDIR /src
ARG UPSTREAM_COMMIT
RUN git init . \
    && git remote add origin https://github.com/prusa3d/prusa-connect.git \
    && git fetch --depth 1 origin "${UPSTREAM_COMMIT}" \
    && git checkout --detach FETCH_HEAD
# Build workspace packages in the same dependency order used by upstream.
COPY packages/standards ./packages/standards
RUN cd packages/typescript && pnpm install --frozen-lockfile
RUN cd packages/typescript && pnpm run build
COPY docs/errors/error-codes.json ./docs/errors/error-codes.json
RUN cd packages/svelte && pnpm install --frozen-lockfile --ignore-scripts && pnpm run build
COPY packages/fractal/client ./packages/fractal/client
RUN cd packages/fractal/client && pnpm install --frozen-lockfile && pnpm run build
COPY frontend ./frontend
RUN cd frontend && pnpm install --frozen-lockfile
RUN cd frontend && pnpm run build && test -f dist/index.html

FROM --platform=$BUILDPLATFORM golang:1.26.11-trixie AS upstream-builder
ARG UPSTREAM_COMMIT
ARG TARGETOS
ARG TARGETARCH
ARG TARGETVARIANT
ARG GOARM
ENV CGO_ENABLED=0
WORKDIR /src
RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates \
    && rm -rf /var/lib/apt/lists/*
RUN git init . \
    && git remote add origin https://github.com/prusa3d/prusa-connect.git \
    && git fetch --depth 1 origin "${UPSTREAM_COMMIT}" \
    && git checkout --detach FETCH_HEAD
RUN go mod download
COPY --from=app-builder /src/frontend/dist ./internal/transport/http/httpapi/appdist
RUN go run ./cmd/compress-app ./internal/transport/http/httpapi/appdist
RUN case "${TARGETARCH}" in \
      amd64) export GOARCH=amd64 ;; \
      arm64) export GOARCH=arm64 ;; \
      arm) export GOARCH=arm; if [ "${TARGETVARIANT}" = "v6" ]; then export GOARM=6; else export GOARM=7; fi ;; \
      *) echo "Unsupported TARGETARCH=${TARGETARCH}" >&2; exit 1 ;; \
    esac \
    && export GOOS="${TARGETOS:-linux}" \
    && go build -v -tags "full diagnostics observability postgres" \
       -ldflags="-X github.com/prusa3d/prusa-connect/internal/kernel/version.stamped=0.1.0-beta.3-ha-camera-fix" \
       -o /prusa_connect ./cmd/prusa-connect

FROM ghcr.io/prusa3d/prusa-connect:0.1.0-beta.3
USER root
COPY --from=upstream-builder /prusa_connect /prusa_connect
RUN apt-get update \
    && apt-get install -y --no-install-recommends util-linux nginx-light \
    && rm -rf /var/lib/apt/lists/* \
    && rm -f /etc/nginx/sites-enabled/default
COPY nginx.conf /etc/nginx/nginx.conf
COPY run.sh /run.sh
RUN chmod 0755 /run.sh
EXPOSE 8080/tcp 8189/udp
ENTRYPOINT ["/run.sh"]
CMD ["core"]
