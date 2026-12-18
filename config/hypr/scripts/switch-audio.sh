#!/usr/bin/env bash

# cycle the default audio output (sink) or input (source)
# usage: switch-audio.sh input|output

# pick the device type and its swayosd label and icon
case "${1:-}" in
output)
  kind="output"
  devices=$(wpctl list audio sinks)
  label="Output: "
  icon="audio-card"
  ;;
input)
  kind="input"
  devices=$(wpctl list audio sources)
  label="Input: "
  icon="audio-input-microphone"
  ;;
*)
  echo "usage: $0 output|input" >&2
  exit 1
  ;;
esac

ids=()
current=0

# wpctl list prints: id<TAB>name<TAB>class<TAB>* (the * marks the default)
# collect the ids and find the index of the current default
while IFS=$'\t' read -r id _name _class default; do
  [[ -z $id ]] && continue
  [[ $default == "*" ]] && current=${#ids[@]}
  ids+=("$id")
done <<<"$devices"

# no matching devices to switch between
((${#ids[@]})) || exit 1

# switch to the next device, wrapping back to the first
next=$(((current + 1) % ${#ids[@]}))
id=${ids[$next]}

wpctl set-default "$id" || exit 1

inspect=$(wpctl inspect "$id")

# bluetooth sinks keep their icon on the linked device object
device_id=$(awk -F'"' '/device.id =/{print $2; exit}' <<<"$inspect")
if [[ -n $device_id ]]; then
  inspect+=$'\n'$(wpctl inspect "$device_id")
fi

# use the device's icon when its name maps to a standard freedesktop icon
device_icon=$(awk -F'"' '/device.icon-name =/{print $2; exit}' <<<"$inspect")
if [[ $kind == output ]]; then
  case "$device_icon" in
  audio-headphones*) icon="audio-headphones" ;;
  audio-headset*) icon="audio-headset" ;;
  audio-speakers*) icon="audio-speakers" ;;
  esac
fi

# fall back to headphones for outputs whose name or description says so
if [[ $kind == output && $icon == audio-card ]] && grep -qiE 'headphone|headset|earbud|buds' <<<"$inspect"; then
  icon="audio-headphones"
fi

# show the selected device's description in the osd
description=$(awk -F'"' '/node.description =/{print $2; exit}' <<<"$inspect")
swayosd-client --custom-message "$label${description:-$id}" --custom-icon "$icon" --duration 2000
