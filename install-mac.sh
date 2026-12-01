#!/bin/bash
# Odigma Notes installer for Apple Silicon Macs.
set -euo pipefail
URL="https://github.com/ram6363/odigma-notes-releases/releases/download/v0.6.2/OdigmaNotes-0.6.2-Mac-AppleSilicon.dmg"
SHA="31cd91d1b05d8c15ba530da6d278494802ea32f6e31fa6ad9100e5ff9baa3dfa"
APP="Odigma Notes.app"

[ "$(uname -m)" = "arm64" ] || { echo "This build is for Apple Silicon (M1-M4) Macs only."; exit 1; }
TMP=$(mktemp -d); trap 'hdiutil detach -quiet "$TMP/mnt" 2>/dev/null || true; rm -rf "$TMP"' EXIT

echo "Downloading Odigma Notes..."
curl -fL --progress-bar "$URL" -o "$TMP/app.dmg"
echo "$SHA  $TMP/app.dmg" | shasum -a 256 -c - >/dev/null || { echo "Download check failed (SHA-256 mismatch). Nothing was installed."; exit 1; }

hdiutil attach -quiet -nobrowse -mountpoint "$TMP/mnt" "$TMP/app.dmg"
pkill -x "Odigma Notes" 2>/dev/null || true
rm -rf "/Applications/$APP"
ditto "$TMP/mnt/$APP" "/Applications/$APP"

echo "Installed to /Applications. Opening..."
open "/Applications/$APP"
echo "Allow Microphone, Screen & System Audio Recording and Accessibility when macOS asks."
