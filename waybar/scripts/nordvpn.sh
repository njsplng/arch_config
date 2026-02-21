#!/bin/bash

# Check status
status=$(nordvpn status | grep "Status" | awk '{print $2}')

if [ "$status" = "Connected" ]; then
    # Extract country name (e.g., "United States")
    # We use cut to handle multi-word countries correctly
    country=$(nordvpn status | grep "Country" | cut -d ':' -f 2 | xargs)
    
    # Optional: Map common countries to 2-letter codes or short names for compactness
    # You can remove this block if you prefer full names
    case "$country" in
        "United States") country="USA" ;;
        "United Kingdom") country="UK" ;;
        "Netherlands") country="NL" ;;
        "Germany") country="DE" ;;
        "France") country="FR" ;;
		"Lithuania") country="LT" ;;
    esac
    
    echo "$country"
else
    echo "Off"
fi

