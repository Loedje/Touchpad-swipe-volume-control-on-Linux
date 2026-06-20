#!/usr/bin/env bash
# Removes the touchpad swipe volume control. Per-user, no root.
# (Leaves your `input` group membership alone; remove it yourself with
#  sudo gpasswd -d "$USER" input  if nothing else needs it.)
set -euo pipefail

BIN="$HOME/.local/bin/volume-control"
UNIT_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user"

systemctl --user disable --now touchpad-volume.service 2>/dev/null || true
rm -f "$UNIT_DIR/touchpad-volume.service"
systemctl --user daemon-reload
rm -f "$BIN"
echo "Done — service stopped and removed."
