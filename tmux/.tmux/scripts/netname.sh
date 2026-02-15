#!/usr/bin/env bash
# Prefer Wi-Fi SSID if present, else active connection name, else "offline"

ssid=""
if command -v nmcli >/dev/null 2>&1; then
  ssid="$(nmcli -t -f ACTIVE,SSID dev wifi 2>/dev/null | awk -F: '$1=="yes" {print $2; exit}')"
  if [ -z "$ssid" ]; then
    ssid="$(nmcli -t -f NAME,DEVICE con show --active 2>/dev/null | awk -F: 'NR==1{print $1; exit}')"
  fi
fi

if [ -z "$ssid" ]; then
  echo "📡 offline"
else
  # keep it short
  echo "📶 ${ssid:0:18}"
fi
