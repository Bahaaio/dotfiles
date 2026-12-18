#!/usr/bin/env bash

# watch the battery and show osd notifications for state changes and low battery

LOW_THRESHOLD=15
REARM_MARGIN=5

notify() {
  swayosd-client --custom-message "$1" --custom-icon "$2" --duration "${3:-2000}"
}

read_battery() {
  status=""
  capacity=0
  for bat in /sys/class/power_supply/BAT*; do
    [[ -r $bat/status && -r $bat/capacity ]] || continue
    status=$(<"$bat/status")
    capacity=$(<"$bat/capacity")
    break
  done
  [[ $capacity =~ ^[0-9]+$ ]] || capacity=0
}

# map percentage to the nearest battery-level icon, adding a state suffix when available
battery_icon() {
  local status=$1 capacity=$2
  local icon="battery-level-$(((capacity + 5) / 10 * 10))"
  case "$status" in
  Charging) icon+="-charging" ;;
  Full) [[ $capacity -ge 100 ]] && icon+="-charged" || icon+="-plugged-in" ;;
  "Not charging") icon+="-plugged-in" ;;
  esac
  echo "$icon"
}

check() {
  read_battery
  [[ -n $status ]] || return

  if [[ $status != "$prev_status" ]]; then
    case "$status" in
    Charging)
      notify "Charging · $capacity%" "$(battery_icon "$status" "$capacity")"
      low_notified=0
      ;;
    Discharging)
      notify "On battery · $capacity%" "$(battery_icon "$status" "$capacity")"
      ;;
    "Not charging")
      notify "Not charging · $capacity%" "$(battery_icon "$status" "$capacity")"
      low_notified=0
      ;;
    Full)
      notify "Charged · $capacity%" "$(battery_icon "$status" "$capacity")"
      low_notified=0
      ;;
    esac
    prev_status=$status
  fi

  if [[ $status == Discharging ]]; then
    if ((capacity <= LOW_THRESHOLD)) && ((low_notified == 0)); then
      notify "Low battery · $capacity%" "$(battery_icon "$status" "$capacity")" 5000
      low_notified=1
    elif ((capacity > LOW_THRESHOLD + REARM_MARGIN)); then
      low_notified=0
    fi
  fi
}

# seed the state without notifying at login
read_battery
prev_status=$status
low_notified=0
if [[ $status == Discharging ]] && ((capacity <= LOW_THRESHOLD)); then
  low_notified=1
fi

# react to power_supply uevents, with a periodic fallback in case capacity changes are silent
exec 3< <(udevadm monitor --subsystem-match=power_supply --udev)
while true; do
  check
  read -r -t 60 -u 3 _ || true
done
