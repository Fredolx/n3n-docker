FROM docker.io/library/debian:13-slim
LABEL org.opencontainers.image.source="https://github.com/Fredolx/n3n-docker"
LABEL org.opencontainers.image.description="Unofficial n3n image. n3n source: https://github.com/n42n/n3n"
LABEL org.opencontainers.image.licenses="GPL-3.0-only"

ARG VERSION
ADD https://github.com/n42n/n3n/releases/download/${VERSION}/n3n_${VERSION}-1_amd64.deb /tmp/n3n.deb
RUN apt-get update && apt-get install -y --no-install-recommends /tmp/n3n.deb && n3n-supernode help version
ENTRYPOINT ["/usr/sbin/n3n-edge"]
CMD ["start"]
