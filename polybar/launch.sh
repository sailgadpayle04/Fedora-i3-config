#!/usr/bin/env bash
# Restart polybar, one bar per connected monitor
killall -q -u "$USER" polybar
while pgrep -u "$UID" -x polybar >/dev/null; do sleep 0.1; done
for m in $(polybar --list-monitors | cut -d: -f1); do
  MONITOR=$m polybar main >"/tmp/polybar-$UID-$m.log" 2>&1 &
done
