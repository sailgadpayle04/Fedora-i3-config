#!/usr/bin/env bash
# Bluetooth status for polybar; "toggle" switches the adapter on or off
powered() { timeout 3 bluetoothctl show | grep -q 'Powered: yes'; }
if [ "$1" = toggle ]; then
  if powered; then timeout 5 bluetoothctl power off; else timeout 5 bluetoothctl power on; fi >/dev/null
  exit
fi
if powered; then
  n=$(timeout 3 bluetoothctl devices Connected | grep -c '^Device')
  [ "$n" -gt 0 ] && echo "%{T3}%{F#7aa2f7}%{F-}%{T-} $n" || echo "%{T3}%{F#7aa2f7}%{F-}%{T-} on"
else
  echo "%{T3}%{F#565f89}%{F-}%{T-} off"
fi
