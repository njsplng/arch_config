#!/usr/bin/env zsh

## Adjust GPU lights based on reported load
TIMEOUT=0.5
THRESHOLD=0

get_gpu_load() {
    nvidia-smi --query-gpu=memory.used,memory.total --format=csv,noheader,nounits | \
    awk -F', ' '{printf "%.1f\n", ($1/$2)*100}'
}

normalise_load() {
    actual_load=$(get_gpu_load)
    numerator=$(($actual_load-$THRESHOLD))*100
    denominator=$((100-$THRESHOLD))
    if (($numerator>0)); then
	echo $(($numerator/$denominator))
    else
        echo 0
    fi
}

calculate_brightness() {
    if (($1 <= 10)); then
        echo 0
    elif ((10 < $1 && $1 <= 30)); then
	echo 20
    elif ((30 < $1 && $1 <= 50)); then
	echo 40
    elif ((50 < $1 && $1 <= 70)); then
	echo 60
    elif ((70 < $1 && $1 <= 90)); then
	echo 80
    elif ((90 < $1)); then
	echo 100
    fi
}

old_brightness=0
while true; do
    new_brightness=$(calculate_brightness $(normalise_load))
    if (($old_brightness != $new_brightness)); then 
	openrgb -d 0 -b $new_brightness &> /dev/null
    fi
    old_brightness=$new_brightness
    sleep $TIMEOUT
done
