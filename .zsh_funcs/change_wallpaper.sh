#!/usr/bin/env zsh
STATE_FILE="/tmp/current_wallpaper_id"
change_wallpaper() {
    # Run the entire logic in a background subshell to detach TTY, then wait for it.
    local idx="$1"
    local files=(/home/$USER/.config/wallpapers/wallpaper$idx.(png|jpg|jpeg)(N))
    wallpaper_path="${files[1]}"

    if [[ ! -a $wallpaper_path ]]; then
        echo "File does not exist!"
        return 1
    fi

    (
        # CLOSING STDIN IS THE KEY
        # < /dev/null ensures no process inside can receive the "ok:true" injection
        exec < /dev/null 
        exec > /dev/null 2>&1

        hyprctl hyprpaper wallpaper "DP-1, $wallpaper_path, cover"

        # Run your noisy commands here
        # Even if they try to echo, the descriptors are already redirected to null
        wpg -s "$wallpaper_path"
        spicetify watch -s & sleep 0.05 && pkill spicetify
        hyprctl reload

        echo "$idx" > "/tmp/current_wallpaper_id"
        # pkill -RTMIN+1 waybar

    )
}
