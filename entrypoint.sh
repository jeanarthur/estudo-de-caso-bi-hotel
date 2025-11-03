#!/bin/bash
set -e

# Se VNC_NOPASS=true, não criar senha
if [ "${VNC_NOPASS:-false}" = "true" ]; then
  echo "VNC_NOPASS=true -> não gero /root/.vnc/passwd"
else
  : "${VNC_PASSWORD:=vncpass}"
  mkdir -p /root/.vnc
  # cria passwd apenas se não existir
  if [ ! -f /root/.vnc/passwd ]; then
    printf "%s\n" "$VNC_PASSWORD" "$VNC_PASSWORD" | x11vnc -storepasswd - >/root/.vnc/passwd 2>/dev/null || true
    chown root:root /root/.vnc/passwd || true
    chmod 600 /root/.vnc/passwd || true
  fi
fi

# garante permissões do socket-dir
mkdir -p /var/run
chown root:root /var/run || true

exec "$@"
