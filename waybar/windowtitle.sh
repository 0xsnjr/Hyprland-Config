#!/usr/bin/env bash

# Get the active window's application class
app_class=$(hyprctl activewindow -j | jq -r '.class')

# If null or empty, set default
if [ -z "$app_class" ] || [ "$app_class" = "null" ]; then
    app_class="Hyprland"
fi

# Convert to title case
app_title=$(echo "$app_class" | awk '{
    for(i=1;i<=NF;i++){
        $i=toupper(substr($i,1,1)) tolower(substr($i,2))
    }
    print
}')

echo "$app_title"

