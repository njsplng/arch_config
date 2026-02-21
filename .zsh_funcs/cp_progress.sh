#!/usr/bin/env zsh
cp_progress() {
    local src="$1"
    local dst="$2"
    
    # Handle recursive case
    if [[ "$#" -ge 3 && "$1" == "-r" ]]; then
        shift  # Remove -r flag
        src="$1"
        dst="$2"
        # Use tar with pv for recursive copy
        tar -cf - "$src" | pv -s $(du -sb "$src" | awk '{print $1}') | tar -xf - -C "$dst"
    else
        # Regular copy
        if [[ -d "$dst" ]]; then
            # Destination is a directory, so copy to it with original filename
            pv "$src" > "${dst}/${src##*/}"
        else
            # Destination is a file path
            pv "$src" > "$dst"
        fi
    fi
}
