# OpenPanel Dockerfile for Coolify Deployment
# https://github.com/stefanpejcic/OpenPanel
#
# This Dockerfile installs OpenPanel on Ubuntu 22.04
# Build and run with:
#   docker build -t openpanel .
#   docker run -d --privileged -p 2087:2087 -p 2083:2083 openpanel

FROM ubuntu:22.04

LABEL maintainer="OpenPanel Team"
LABEL description="Web hosting control panel built around containers"

# Environment variables
ENV PANEL_VERSION=1.7.57
ENV DEBIAN_FRONTEND=noninteractive
ENV TERM=xterm-256color

# Install OpenPanel
RUN apt-get update && \
    curl -sSL https://openpanel.com/install | bash -s -- \
        --version="${PANEL_VERSION}" \
        --skip-apt-update \
        --skip-firewall \
        --skip-dns-server \
        --no-waf \
        --post-install=/dev/null && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Expose ports
EXPOSE 2087 2083

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD curl -f http://localhost:2087/health || exit 1

# Start command
CMD ["tail", "-f", "/dev/null"]