#!/bin/bash

options="󰐥 Shutdown\n󰑓 Restart\n󰒲 Suspend\n󰍃 Logout"

chosen=$(echo -e "$options" | rofi -dmenu -p "Power")

case "$chosen" in
    "󰐥 Shutdown") systemctl poweroff ;;
    "󰑓 Restart") systemctl reboot ;;
    "󰒲 Suspend") systemctl suspend ;;
    "󰍃 Logout") i3-msg exit ;;
esac
