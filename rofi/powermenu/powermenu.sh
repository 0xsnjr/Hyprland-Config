#!/usr/bin/env bash

theme="$HOME/.config/rofi/powermenu/theme.rasi"

# Icons (reliable Nerd Font)
shutdown=" "
reboot=" "
lock=" "
suspend=" "
logout=" "

chosen=$(printf "%s\n" \
    "$shutdown" \
    "$reboot" \
    "$lock" \
    "$suspend" \
    "$logout" \
    | rofi -dmenu -theme "$theme" -p "Power Menu")

case "$chosen" in
    "$shutdown") systemctl poweroff ;;
    "$reboot") systemctl reboot ;;
    "$lock") loginctl lock-session ;;
    "$suspend") systemctl suspend ;;
    "$logout") hyprctl dispatch exit ;;
esac
