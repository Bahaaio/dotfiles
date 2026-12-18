#!/usr/bin/env bash

LANGS="eng"

SELECTION=$(slurp 2>/dev/null)
[[ -z "$SELECTION" ]] && exit 1

TEXT=$(grim -g "$SELECTION" - | tesseract -l "$LANGS" - - 2>/dev/null)
[[ -z "$TEXT" ]] && exit 1

wl-copy "$TEXT" &&
  swayosd-client --custom-message "Copied selection to clipboard" \
    --custom-icon edit-copy \
    --duration 2000
