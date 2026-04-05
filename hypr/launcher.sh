#!/bin/bash

LOCKFILE="/tmp/rofi-launch.lock"

# Prevent double execution
if [ -f "$LOCKFILE" ]; then
    exit 0
fi

touch "$LOCKFILE"

pkill waybar

rofi -show drun

while pgrep -x rofi >/dev/null; do
    sleep 0.1
done

pgrep -x waybar >/dev/null || waybar >/dev/null 2>&1 &

rm -f "$LOCKFILE"
