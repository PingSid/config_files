#!/bin/bash

DIR="$HOME/Pictures/Wallpapers"
STATE="$HOME/.cache/wall_index"

# Get all images (sorted nicely)
mapfile -t WALLS < <(ls "$DIR"/*.{jpg,jpeg,png,webp} 2>/dev/null | sort -V)

COUNT=${#WALLS[@]}
[ "$COUNT" -eq 0 ] && exit 1

# Start at 0 if no state
[ ! -f "$STATE" ] && echo 0 > "$STATE"

INDEX=$(cat "$STATE")

# Direction
if [ "$1" = "prev" ]; then
    INDEX=$((INDEX - 1))
else
    INDEX=$((INDEX + 1))
fi

# Wrap around
[ "$INDEX" -ge "$COUNT" ] && INDEX=0
[ "$INDEX" -lt 0 ] && INDEX=$((COUNT - 1))

# Set wallpaper
hyprctl hyprpaper wallpaper "eDP-1,${WALLS[$INDEX]}"

# Save position
echo "$INDEX" > "$STATE"
