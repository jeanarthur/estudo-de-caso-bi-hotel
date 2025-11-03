#!/bin/bash
set -e

# Espera o display :0 ficar disponível (máx 20s)
for i in $(seq 1 20); do
  if xdpyinfo -display :0 >/dev/null 2>&1; then
    break
  fi
  echo "aguardando Xvfb (:0) ... ($i/20)"
  sleep 1
done

if [ "${VNC_NOPASS:-false}" = "true" ]; then
  echo "Iniciando x11vnc SEM senha (inseguro)."
  exec /usr/bin/x11vnc -display :0 -forever -nopw -shared -rfbport 5900
else
  echo "Iniciando x11vnc usando /root/.vnc/passwd (se existir)."
  exec /usr/bin/x11vnc -display :0 -forever -usepw -shared -rfbport 5900
fi
