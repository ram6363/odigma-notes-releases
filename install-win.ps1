# Odigma Notes installer for Windows (x64).
$ErrorActionPreference = 'Stop'
$url = 'https://github.com/ram6363/odigma-notes-releases/releases/download/v0.6.0/OdigmaNotes-0.6.0-Windows-Setup.exe'
$sha = '2B41EF8E844223D5DF6A1435B10DFE0731C0CAEADDFE34AC8E90BAC71350173A'
$exe = Join-Path $env:TEMP 'OdigmaNotes-Setup.exe'

Write-Host 'Downloading Odigma Notes...'
$ProgressPreference = 'SilentlyContinue'
Invoke-WebRequest -Uri $url -OutFile $exe -UseBasicParsing
if ((Get-FileHash $exe -Algorithm SHA256).Hash -ne $sha) { Remove-Item $exe; throw 'Download check failed (SHA-256 mismatch). Nothing was installed.' }

Write-Host 'Installing...'
Start-Process -FilePath $exe -ArgumentList '/S' -Wait
Remove-Item $exe

$lnk = Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs\Odigma Notes.lnk'
if (Test-Path $lnk) { Start-Process $lnk }
Write-Host 'Done. Odigma Notes is in the Start menu.'
