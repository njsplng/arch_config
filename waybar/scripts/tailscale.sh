#!/bin/bash

# Get the current backend state
status=$(tailscale status --json | jq -r .BackendState)

case "$status" in
    "Running")
        echo "R"
        ;;
    "Stopped")
        echo "S"
        ;;
    "NeedsLogin")
        echo "L"
        ;;
    *)
        # Optional: Handle transitional states like "Starting"
        echo "?" 
        ;;
esac

