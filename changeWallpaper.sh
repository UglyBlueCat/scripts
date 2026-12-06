#!/bin/bash

# Make sure we can connect to the desktop environment
export DISPLAY=":0"
export DBUS_SESSION_BUS_ADDRESS="unix:path=/run/user/$(id -u)/bus"

IMAGE_FOLDER=${HOME}/MEGA/Pictures/Astronomical
IMAGES=($IMAGE_FOLDER/*)
RANDOM_IMAGE=`printf "%s\n" "${IMAGES[RANDOM % ${#IMAGES[@]}]}"`

gsettings set org.gnome.desktop.background picture-uri "file://${RANDOM_IMAGE}"
gsettings set org.gnome.desktop.background picture-uri-dark "file://${RANDOM_IMAGE}"

