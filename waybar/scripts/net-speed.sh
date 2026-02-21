#!/bin/bash
# Returns download speed in MB/s
rx_path="/sys/class/net/wlp0s20f3/statistics/rx_bytes" # Change wlan0 to your interface
tx_path="/sys/class/net/wlp0s20f3/statistics/tx_bytes"

rx1=$(cat $rx_path)
tx1=$(cat $tx_path)
sleep 1
rx2=$(cat $rx_path)
tx2=$(cat $tx_path)

# Calculate bytes per second
rx_bps=$((rx2 - rx1))
tx_bps=$((tx2 - tx1))

# Convert to MB (1024*1024 = 1048576) and format
rx_mb=$(echo "scale=1; $rx_bps / 1048576" | bc)
tx_mb=$(echo "scale=1; $tx_bps / 1048576" | bc)

# Output squished format
echo "↓${rx_mb}M↑${tx_mb}M"

