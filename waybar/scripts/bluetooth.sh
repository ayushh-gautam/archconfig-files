#!/bin/bash

# Check if bluetooth is powered on
POWERED=$(bluetoothctl show | grep "Powered" | awk '{print $2}')

if [ "$POWERED" = "no" ]; then
    echo "󰂯 Off"
    exit 0
fi

# Check connected devices
CONNECTED=$(bluetoothctl info | grep "Device " | awk '{print $2}')

if [ -z "$CONNECTED" ]; then
    echo " On"
    exit 0
fi

# Get Alias (pretty name)
ALIAS=$(bluetoothctl info "$CONNECTED" | grep "Alias" | cut -d' ' -f2- | sed 's/^ *//;s/ *$//')

# Get battery 
BATTERY=$(bluetoothctl info "$CONNECTED" | grep "Battery Percentage" | grep -o "(.*)" | tr -d '()')

# If battery unreadable, show no battery
if [ -z "$BATTERY" ]; then
    echo " $ALIAS"
    exit 0
fi

# If all good — show:
#  Name — battery%
echo " $ALIAS — ${BATTERY}%"

