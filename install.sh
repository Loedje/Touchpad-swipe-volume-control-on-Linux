#!/usr/bin/env bash
# Installs the touchpad swipe volume control as an autostarting user service.
# Fully per-user, no root. Prerequisite: you must be in the `input` group
# (one-time:  sudo usermod -aG input "$USER"  then log out and back in).
set -euo pipefail

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN="$HOME/.local/bin/volume-control"
UNIT_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user"

echo "Installing $BIN ..."
install -D -m 0755 "$SRC_DIR/volume-control.py" "$BIN"

echo "Installing $UNIT_DIR/touchpad-volume.service ..."
mkdir -p "$UNIT_DIR"
cat > "$UNIT_DIR/touchpad-volume.service" <<EOF
[Unit]
Description=Touchpad swipe volume control

[Service]
ExecStart=/usr/bin/python3 $BIN
Restart=on-failure
RestartSec=2

[Install]
WantedBy=default.target
EOF

systemctl --user daemon-reload
systemctl --user enable --now touchpad-volume.service
echo "Done — running now and will start on every login."
