# Odigma Notes — installers

Private meeting notes that never leave your computer. Internal test builds; the source code is private.

## Windows 10/11
**Download and double-click:** [OdigmaNotes-Windows-Setup.exe](https://github.com/ram6363/odigma-notes-releases/releases/latest/download/OdigmaNotes-Windows-Setup.exe)
If *“Windows protected your PC”* appears, click **More info → Run anyway**.

Or in **PowerShell**:
```
irm https://raw.githubusercontent.com/ram6363/odigma-notes-releases/main/install-win.ps1 | iex
```

## macOS (Apple Silicon M1–M4)
In **Terminal**:
```
curl -fsSL https://raw.githubusercontent.com/ram6363/odigma-notes-releases/main/install-mac.sh | bash
```
Allow Microphone, Screen & System Audio Recording and Accessibility when asked.
(A browser-downloaded `.dmg` shows “damaged” because the app isn't notarized yet — use the command.)

## Linux (Ubuntu 24.04+ / Mint 22+)
```
curl -fsSL https://raw.githubusercontent.com/ram6363/odigma-notes-releases/main/install-linux.sh | bash
```
Then close Chrome fully once and reopen it, so speaker names work.

## After installing
1. *Settings → AI notes → Summary models* → **Download** a model, then **Use**. Keep the app open until 100 %.
2. Click the avatar (top right) to set your name.
3. Join a meeting — the popup asks to record.

Each command checks the installer's SHA‑256 fingerprint before installing. Problems? Send the log:
Windows `%APPDATA%\com.meetily.ai\logs\Odigma Notes.log` · macOS `~/Library/Logs/com.meetily.ai/` · Linux `~/.local/share/com.meetily.ai/logs/`.
