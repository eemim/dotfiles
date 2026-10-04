#!/usr/bin/env bash
# ~/.config/waybar/scripts/powermenu.sh
# Confirmation menu for power actions, shown via wofi.

options="⏻ Shutdown\n Reboot\n Lock\n Logout"

chosen=$(echo -e "$options" | wofi --dmenu --cache-file /dev/null --prompt "Power menu" --width 250 --height 220)

case "$chosen" in
    *Shutdown*)
        systemctl poweroff
        ;;
    *Reboot*)
        systemctl reboot
        ;;
    *Lock*)
        hyprlock
        ;;
    *Logout*)
        hyprctl dispatch exit
        ;;
    *)
        exit 0
        ;;
esac
