#!/bin/bash

HEADPHONE="analog-output-headphones"
LINEOUT="analog-output-lineout"
SPEAKER="analog-output-speaker"

# Find the sink number
SINK=$(pactl list sinks | grep "Sink #" | grep -o '[0-9]*')

if [ -z "$SINK" ]; then
    exit 1
fi

# Try to detect current port
CURRENT_PORT=$(pactl list sinks | awk '/Active Port:/ {print $3}')

# If no port detected, default to headphones
if [ -z "$CURRENT_PORT" ]; then
    CURRENT_PORT="$HEADPHONE"
fi

if [[ "$1" == "headphones" ]]; then
    pactl set-sink-port "$SINK" "$HEADPHONE"
else
    pactl set-sink-port "$SINK" "$LINEOUT"
fi
