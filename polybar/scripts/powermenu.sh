#!/usr/bin/env bash
menu() { dmenu -i -p "$1" -nb '#1a1b26' -nf '#c0caf5' -sb '#7aa2f7' -sf '#1a1b26' -fn 'JetBrains Mono-11'; }
choice=$(printf '%s\n' Lock Suspend 'Log out' Reboot 'Shut down' | menu Power) || exit
case $choice in
  Lock) loginctl lock-session; exit ;;
  Suspend) systemctl suspend; exit ;;
  'Log out'|Reboot|'Shut down') ;;
  *) exit ;;
esac
[ "$(printf 'No\nYes\n' | menu "$choice?")" = Yes ] || exit
case $choice in
  'Log out') i3-msg exit ;;
  Reboot) systemctl reboot ;;
  'Shut down') systemctl poweroff ;;
esac
