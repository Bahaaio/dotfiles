#!/usr/bin/env bash

CONFIG_FILE="$HOME/.config/hypr/modules/touchpad.lua"

if grep -q 'enabled *= *true' "$CONFIG_FILE"; then
  sed -i 's/enabled *= *true/enabled = false/' "$CONFIG_FILE"
  MSG="Touchpad OFF"
  ICON="touchpad-disabled"
else
  sed -i 's/enabled *= *false/enabled = true/' "$CONFIG_FILE"
  MSG="Touchpad ON"
  ICON="input-touchpad"
fi

swayosd-client --custom-message "$MSG" --custom-icon "$ICON"
