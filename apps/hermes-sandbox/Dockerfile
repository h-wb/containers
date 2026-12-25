# syntax=docker/dockerfile:1
# The shell Hermes Agent runs its terminal, file and code tools in, over SSH
# (h-wb/home-ops kubernetes/apps/main/llm/hermes-sandbox). No secrets live in
# the image: the host key and authorized_keys are mounted at runtime.
FROM docker.io/library/debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979

ARG VERSION

# /opt/data is the gateway's HOME: Hermes v1.1.1 expands ~ there before reading in the sandbox.
# The password is '*', not the locked '!': sshd refuses key logins to a locked account.
RUN apt-get -o Acquire::Retries=3 update \
    && DEBIAN_FRONTEND=noninteractive apt-get -o Acquire::Retries=3 install -y --no-install-recommends \
        bash \
        ca-certificates \
        file \
        git \
        jq \
        less \
        openssh-server \
        poppler-utils \
        procps \
        python-is-python3 \
        python3 \
        python3-venv \
        ripgrep \
        tar \
        unzip \
        xz-utils \
    && rm -rf /var/lib/apt/lists/* /etc/ssh/ssh_host_* \
    && useradd --uid 1000 --user-group --create-home --home-dir /home/agent --shell /bin/bash agent \
    && usermod --password '*' agent \
    && mkdir -p /etc/hermes-sandbox/ssh \
    && mkdir -p /opt \
    && ln -s /home/agent /opt/data

COPY sshd_config /etc/ssh/sshd_config

USER 1000:1000
WORKDIR /home/agent
EXPOSE 2222
CMD ["/usr/sbin/sshd", "-D", "-e"]
