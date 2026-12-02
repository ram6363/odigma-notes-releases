#!/bin/bash
# Odigma Notes installer for Apple Silicon Macs.
set -euo pipefail
URL="https://github.com/ram6363/odigma-notes-releases/releases/download/v0.6.3/OdigmaNotes-0.6.3-Mac-AppleSilicon.dmg"
SHA="75da08cd2fe3186fced3f84ba66c3ee36f80f232e3a3065ba0860cc7c54ee368"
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
