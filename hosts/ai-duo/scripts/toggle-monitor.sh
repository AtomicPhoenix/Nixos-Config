#!/usr/bin/env bash
if [[ $(get-kbd-connected) -eq 1 ]]; then
  notify-send "Disabling Second Monitor"
  hyprctl eval 'hl.monitor({ output = "eDP-2", disabled = true })'
else
  notify-send "Enabling Second Monitor"
  hyprctl eval 'hl.monitor({ output = "eDP-2", disabled = false})'
fi
