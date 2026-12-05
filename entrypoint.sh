#!/bin/sh
set -e

if [ -w /etc/ssh ]; then
    ssh-keygen -A
fi

exec /usr/sbin/sshd -D -e "$@"
