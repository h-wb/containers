# syntax=docker/dockerfile:1
ARG VERSION
FROM ghcr.io/coder/code-server:${VERSION}

USER 0
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends openssh-server \
    && rm -rf /var/lib/apt/lists/* /etc/ssh/ssh_host_* \
    && install -d -m 0755 /run/sshd \
    && usermod --password '*' coder

COPY sshd_config /etc/ssh/sshd_config
USER 1000:1000
EXPOSE 2222
ENTRYPOINT ["/usr/bin/dumb-init", "--", "/usr/sbin/sshd", "-D", "-e"]
