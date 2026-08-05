FROM bitnamilegacy/postgresql:16

USER root

ARG WALG_VERSION=v3.0.5

RUN install_packages curl ca-certificates \
    && curl -L -o /tmp/wal-g.tar.gz \
       https://github.com/wal-g/wal-g/releases/download/${WALG_VERSION}/wal-g-pg-ubuntu-20.04-amd64.tar.gz \
    && tar -xzf /tmp/wal-g.tar.gz -C /tmp \
    && mv /tmp/wal-g-pg-ubuntu-20.04-amd64 /usr/local/bin/wal-g \
    && chmod +x /usr/local/bin/wal-g \
    && rm -rf /tmp/wal-g.tar.gz \
    && echo "postgres:x:1001:1001:PostgreSQL:/tmp:/bin/sh" >> /etc/passwd

USER 1001

