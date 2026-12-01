#!/bin/bash
# Odigma Notes installer for Linux x64 (Ubuntu 24.04 or newer).
set -euo pipefail
URL="https://github.com/ram6363/odigma-notes-releases/releases/download/v0.5.0/OdigmaNotes-0.5.0-Linux-x64.tar.gz"
SHA="49369e9aafb21a34c2b5d1e84bb00adea6081227544c2aa6782db835dfacd612"
DEST="$HOME/.local/opt/odigma-notes"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT

echo "Downloading Odigma Notes..."
curl -fL --progress-bar "$URL" -o "$TMP/app.tar.gz"
echo "$SHA  $TMP/app.tar.gz" | sha256sum -c - >/dev/null || { echo "Download check failed (SHA-256 mismatch). Nothing was installed."; exit 1; }

rm -rf "$DEST"; mkdir -p "$DEST" "$HOME/.local/share/applications" "$HOME/.local/share/icons/hicolor/512x512/apps"
tar -xzf "$TMP/app.tar.gz" -C "$DEST" --strip-components=1
cp "$DEST/icon.png" "$HOME/.local/share/icons/hicolor/512x512/apps/odigma-notes.png"
cat > "$HOME/.local/share/applications/odigma-notes.desktop" <<DESK
[Desktop Entry]
Type=Application
Name=Odigma Notes
Comment=Meeting notes with auto-detect and speaker names
Exec=$DEST/odigma-notes
Path=$DEST
Icon=odigma-notes
Terminal=false
Categories=Office;
StartupWMClass=meetily
DESK
update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
echo "Installed. Open 'Odigma Notes' from the app menu."
echo "For speaker names, start Chrome with --force-renderer-accessibility."
