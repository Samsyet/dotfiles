#!/bin/bash

choice=$(wofi --dmenu -p "Power Menu" <<EOF
Shutdown
Reboot
Sleep
Logout
Lock
EOF
)

case $choice in
  Shutdown) systemctl poweroff ;;
  Reboot) systemctl reboot ;;
  Sleep) systemctl suspend ;;
  Logout) hyprctl dispatch exit ;;
  Lock) hyprlock ;;
esac
