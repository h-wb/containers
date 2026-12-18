#!/bin/sh
set -eu
# Made once on the home volume, so clients keep seeing the same host key.
key=/home/coder/.local/state/code-server-ssh/ssh_host_ed25519_key
install -d -m 0700 "${key%/*}"
[ -f "$key" ] || ssh-keygen -q -t ed25519 -N '' -C code-server -f "$key"
# sshd refuses a group-readable key; a volume fsGroup pass adds group bits.
chmod 0600 "$key"
exec /usr/sbin/sshd -D -e "$@"
