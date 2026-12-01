# Odigma Notes — installers

Internal test builds of Odigma Notes. Source code is private.

**Mac (Apple Silicon)** — open Terminal and paste:
```
curl -fsSL https://raw.githubusercontent.com/ram6363/odigma-notes-releases/main/install-mac.sh | bash
```

**Windows** — open PowerShell and paste:
```
irm https://raw.githubusercontent.com/ram6363/odigma-notes-releases/main/install-win.ps1 | iex
```

**Linux (Ubuntu 24.04+)** — open a terminal and paste:
```
curl -fsSL https://raw.githubusercontent.com/ram6363/odigma-notes-releases/main/install-linux.sh | bash
```

Each script downloads the installer from [Releases](../../releases), checks its SHA-256 fingerprint, and installs it. If the check fails, nothing is installed.
