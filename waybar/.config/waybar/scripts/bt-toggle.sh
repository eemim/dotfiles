#!/usr/bin/env bash
# ~/.config/waybar/scripts/bt-toggle.sh
if bluetoothctl show | grep -q "Powered: yes"; then
    bluetoothctl power off
else
    bluetoothctl power on
fi
