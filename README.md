# Fedora i3 config

My [i3](https://i3wm.org/) window manager and [Polybar](https://github.com/polybar/polybar) setup for Fedora, with a Tokyo Night style bar. Used on Fedora 45 with X11.

## What's included

| Path | Purpose |
| --- | --- |
| `i3/config` | i3 keybindings, window colors and autostart |
| `polybar/config.ini` | Bar layout, colors and modules |
| `polybar/launch.sh` | Restarts Polybar with one bar per monitor |
| `polybar/scripts/bluetooth.sh` | Bluetooth status and on/off toggle |
| `polybar/scripts/powermenu.sh` | Lock, suspend, log out, reboot and shut down menu |
| `install.sh` | Links the configs into `~/.config` |

The bar shows workspaces and the window title on the left, the date and time in the center, and volume, brightness, CPU, memory, Wi-Fi, Ethernet, Bluetooth, battery, tray and power on the right.

## Install

```bash
git clone https://github.com/sailgadpayle04/Fedora-i3-config.git ~/dotfiles
cd ~/dotfiles
./install.sh --packages
```

`--packages` installs the dependencies with `dnf`. Leave it out to only create the links.

The script links `~/.config/i3` and `~/.config/polybar` to this repo, so keep the folder after installing. If you already have those configs, they are renamed to `*.bak-<timestamp>`.

Then log in to an i3 session, or press `Super+Shift+r` if i3 is already running.

<details>
<summary>Install the packages by hand</summary>

```bash
sudo dnf install i3 i3lock xss-lock dex-autostart dmenu polybar xfce4-terminal htop \
  network-manager-applet nm-connection-editor \
  wireplumber pulseaudio-utils pavucontrol brightnessctl bluez \
  psmisc procps-ng \
  jetbrains-mono-fonts fontawesome-7-free-fonts fontawesome-7-brands-fonts \
  google-noto-sans-symbols-2-fonts
```

</details>

## Adjust for your hardware

These values match my laptop and may need changing on yours:

| Setting | File | How to find yours |
| --- | --- | --- |
| Ethernet `interface = enp2s0` | `polybar/config.ini` | `ls /sys/class/net` |
| `battery = BAT1`, `adapter = ACAD` | `polybar/config.ini` | `ls /sys/class/power_supply` |
| Brightness floor `--min-value=3000` | `i3/config` and `polybar/config.ini` | `brightnessctl max` (mine is 65535, so about 5%) |

If your maximum brightness is below 3000, you must lower the floor.

## Keybindings

`Super` is the Windows key.

| Keys | Action |
| --- | --- |
| `Super+Return` | Open a terminal |
| `Super+d` | Open dmenu |
| `Super+q` | Close the focused window |
| `Super+j` `k` `l` `;` or arrows | Focus left, down, up, right |
| `Super+Shift+j` `k` `l` `;` or arrows | Move the window |
| `Super+1` to `Super+0` | Go to workspace 1 to 10 |
| `Super+Shift+1` to `Super+Shift+0` | Move the window to workspace 1 to 10 |
| `Super+h` / `Super+v` | Split horizontally / vertically |
| `Super+s` / `Super+w` / `Super+e` | Stacked / tabbed / split layout |
| `Super+f` | Toggle fullscreen |
| `Super+Shift+Space` | Toggle floating |
| `Super+Space` | Switch focus between tiling and floating |
| `Super+a` | Focus the parent container |
| `Super+r` | Resize mode (`Esc` or `Return` to leave) |
| `Super+Shift+c` | Reload the config |
| `Super+Shift+r` | Restart i3 and Polybar |
| `Super+Shift+e` | Exit i3 |
| Volume, mute and brightness keys | Adjust sound and screen |

## Bar controls

| Module | Action |
| --- | --- |
| Date | Click for the long date |
| Volume | Scroll to adjust, click to mute, right-click for the mixer |
| Brightness | Scroll to adjust |
| CPU / memory | Click to open htop |
| Wi-Fi | Click to edit network connections |
| Bluetooth | Click to turn on or off |
| Power icon | Click for the power menu |

## Troubleshooting

- **The bar doesn't appear:** check the log for each monitor in `/tmp/polybar-<uid>-<monitor>.log`.
- **Icons show as boxes:** install the font packages, run `fc-cache -f`, then restart i3.
- **i3 reports a config error:** run `i3 -C -c ~/.config/i3/config`.

## Uninstall

```bash
rm ~/.config/i3 ~/.config/polybar
```

This removes only the links. Rename your `*.bak-*` folders back to restore your old configs.

## License

[MIT](LICENSE)
