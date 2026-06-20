# Touchpad swipe volume control on Linux

Adjust the system volume with a three-finger swipe on your touchpad. Swipe up to
raise the volume, down to lower it.

It reads gestures straight from `libinput`, so it works under both Wayland and
X11.

## Requirements

- Python 3.8+
- `alsa-utils` (provides `amixer`)
- the `libinput` command-line utility
  - Debian/Ubuntu: `libinput-tools`
  - Fedora: `libinput`
  - Arch: `libinput-tools`
- Membership in the `input` group

## Install

One-time: join the `input` group, then log out and back in for it to take
effect.

```bash
sudo usermod -aG input "$USER"
```

Install the autostart user service (no root needed):

```bash
./install.sh
```

This copies the script to `~/.local/bin/volume-control` and enables a systemd
**user** service (`~/.config/systemd/user/touchpad-volume.service`) that starts
on every login.

## Uninstall

```bash
./uninstall.sh
```

This stops and removes the service and the binary. It leaves your `input`
group membership in place; drop it yourself if nothing else needs it:

```bash
sudo gpasswd -d "$USER" input
```

## Notes & caveats

- **`libinput debug-events` is not a stable interface.** Its output format can
  change between libinput versions, which may break the gesture parsing.
- **`amixer Master`** assumes an ALSA `Master` control exists. On some
  PipeWire-only setups you may prefer `wpctl set-volume @DEFAULT_AUDIO_SINK@`.
- Disable any of your desktop's conflicting three swipe gesture if needed.
