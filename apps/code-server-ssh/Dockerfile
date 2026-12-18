# syntax=docker/dockerfile:1
FROM ghcr.io/coder/code-server:4.151.0@sha256:b38b1610d4571f3d63ef45ee6382ec5737fc333224f3e2e5a10e53bcead028ea

USER 0
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends openssh-server \
    && rm -rf /var/lib/apt/lists/* /etc/ssh/ssh_host_* \
    && install -d -m 0755 /run/sshd \
    && usermod --password '*' coder

COPY sshd_config /etc/ssh/sshd_config
COPY --chmod=0755 entrypoint.sh /usr/local/bin/code-server-ssh
USER 1000:1000
EXPOSE 2222
ENTRYPOINT ["/usr/bin/dumb-init", "--", "/usr/local/bin/code-server-ssh"]
