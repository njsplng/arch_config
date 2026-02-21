#!/usr/bin/env zsh

source ~/.zsh_funcs/change_wallpaper.sh

# Configuration
WALLPAPER_DIR="$HOME/.config/wallpapers"
STATE_FILE="/tmp/current_wallpaper_id"

# Helper with fallback
get_current_id() {
    if [[ -f "$STATE_FILE" ]]; then
        cat "$STATE_FILE"
    else
        echo "1"
    fi
}

# Main Logic
case "$1" in
    "next")
        current=$(get_current_id)
        # Check if next file exists, simplistic approach: increment until fail or max count
        # For a simpler approach, let's assume you have a continuous block or just increment
        next_id=$((current + 1))
        # Optional: Check if next_id exists, wrap to 1 if not
        if [[ -z $WALLPAPER_DIR/wallpaper${next_id}.(png|jpg|jpeg)(N) ]]; then
            next_id=1
        fi
        change_wallpaper "$next_id"
        ;;
    "prev")
        current=$(get_current_id)
        prev_id=$((current - 1))
        if (( prev_id < 1 )); then
             # Find max ID roughly (count files)
             prev_id=$(ls $WALLPAPER_DIR/wallpaper*.(png|jpg|jpeg) | wc -l)
        fi
        change_wallpaper "$prev_id"
        ;;
    "get")
        get_current_id
        ;;
    *)
        # If a number is passed, set it directly
        if [[ "$1" =~ ^[0-9]+$ ]]; then
            change_wallpaper "$1"
        else
            echo "Usage: $0 {next|prev|get|ID}"
        fi
        ;;
esac


