#!/usr/bin/env bash

# watch the battery and show osd notifications for plug changes and low/critical battery

REARM_MARGIN=5
LOW_THRESHOLD=15
CRITICAL_THRESHOLD=5

SOUND_DIR=sounds/freedesktop/stereo
SOUND_DATA_DIRS="$XDG_DATA_HOME:$XDG_DATA_DIRS"
SOUND_PLUG=device-added.oga
SOUND_UNPLUG=device-removed.oga
SOUND_WARNING=dialog-warning.oga

# notification id of the sticky critical alert, closed when charging starts
critical_id=""

# transient on-screen display message
notify() {
  swayosd-client --custom-message "$1" --custom-icon "$2" --duration "${3:-2000}"
}

# sticky critical desktop notification, prints its id
notify_alert() {
  notify-send -u critical -a Battery -i "$2-symbolic" -t 0 -p "$1"
}

# play a sound file from the freedesktop theme in the first xdg data dir that has it
play_sound() {
  local dir
  local -a dirs
  IFS=: read -ra dirs <<<"$SOUND_DATA_DIRS"

  for dir in "${dirs[@]}"; do
    [[ -n $dir && -r $dir/$SOUND_DIR/$1 ]] || continue
    pw-play "$dir/$SOUND_DIR/$1" &>/dev/null &
    return
  done
}

# read battery status/capacity and whether any mains supply is online
read_battery() {
  status=""
  capacity=0
  plugged=0
  local mains_seen=0 p type online

  for p in /sys/class/power_supply/*; do
    [[ -r $p/type ]] || continue
    type=$(<"$p/type")

    case "$type" in
    Battery)
      if [[ -z $status && -r $p/status && -r $p/capacity ]]; then
        status=$(<"$p/status")
        capacity=$(<"$p/capacity")
      fi
      ;;
    Mains)
      [[ -r $p/online ]] || continue
      mains_seen=1
      online=$(<"$p/online")
      [[ $online == 1 ]] && plugged=1
      ;;
    esac
  done

  [[ $capacity =~ ^[0-9]+$ ]] || capacity=0

  # fall back to battery status when no mains supply is exposed
  if ((mains_seen == 0)) && [[ -n $status && $status != Discharging ]]; then
    plugged=1
  fi
}

# map percentage to the nearest battery-level icon, adding a state suffix when plugged in
battery_icon() {
  local status=$1 capacity=$2 plugged=$3
  local icon="battery-level-$(((capacity + 5) / 10 * 10))"

  ((plugged)) || {
    echo "$icon"
    return
  }

  case "$status" in
  Charging) icon+="-charging" ;;
  Full) [[ $capacity -ge 100 ]] && icon+="-charged" || icon+="-plugged-in" ;;
  *) icon+="-plugged-in" ;;
  esac

  echo "$icon"
}

check() {
  read_battery
  [[ -n $status ]] || return

  local icon
  icon=$(battery_icon "$status" "$capacity" "$plugged")

  # notify only on actual plug/unplug transitions
  if ((plugged != prev_plugged)); then
    if ((plugged)); then
      local message="Plugged in"
      [[ $status == Charging ]] && message="Charging"

      notify "$message" "$icon"
      play_sound "$SOUND_PLUG"

      # clear a pending critical alert once power is back
      if [[ -n $critical_id ]]; then
        dunstctl close "$critical_id" &>/dev/null
        critical_id=""
      fi

      low_notified=0
      critical_notified=0
    else
      notify "On battery" "$icon"
      play_sound "$SOUND_UNPLUG"
    fi

    prev_plugged=$plugged
  fi

  # low/critical alerts only while running on battery
  if ((plugged == 0)); then
    if ((capacity <= CRITICAL_THRESHOLD)) && ((critical_notified == 0)); then
      critical_id=$(notify_alert "Battery critical · $capacity%" "$icon")
      play_sound "$SOUND_WARNING"
      critical_notified=1
      low_notified=1
    elif ((capacity <= LOW_THRESHOLD)) && ((low_notified == 0)); then
      notify "Low battery" "$icon" 5000
      play_sound "$SOUND_WARNING"
      low_notified=1
    fi
  fi

  # rearm alerts once the battery is comfortably above each threshold
  if ((capacity > LOW_THRESHOLD + REARM_MARGIN)); then
    low_notified=0
  fi

  if ((capacity > CRITICAL_THRESHOLD + REARM_MARGIN)); then
    critical_notified=0
  fi
}

# seed the state without notifying at login
read_battery
prev_plugged=$plugged
low_notified=0
critical_notified=0

if ((plugged == 0)); then
  ((capacity <= LOW_THRESHOLD)) && low_notified=1
  ((capacity <= CRITICAL_THRESHOLD)) && critical_notified=1
fi

# react to power_supply uevents, with a periodic fallback in case capacity changes are silent
exec 3< <(udevadm monitor --subsystem-match=power_supply --udev)

while true; do
  check
  read -r -t 60 -u 3 _ || true
done
