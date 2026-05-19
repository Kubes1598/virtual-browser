#!/usr/bin/env bash
set -euo pipefail

# Start virtual display
Xvfb :99 -screen 0 "$RESOLUTION" -ac +extension GLX +render -noreset &
sleep 1

# Start VNC server (localhost only)
x11vnc -display :99 -nopw -listen localhost -xkb -forever -shared &
sleep 1

# Start noVNC websocket proxy
websockify --web /usr/share/novnc 6080 localhost:5900 &
sleep 1

# Launch Chromium in kiosk mode
chromium \
  --display=:99 \
  --no-sandbox \
  --disable-gpu \
  --disable-dev-shm-usage \
  --kiosk \
  --new-window \
  "about:blank" &

# Keep container running
wait
