# Odigma Notes installer for Windows (x64).
$ErrorActionPreference = 'Stop'
$url = 'https://github.com/ram6363/odigma-notes-releases/releases/download/v0.5.0/OdigmaNotes-0.5.0-Windows-Setup.exe'
$sha = '8BF4C761D8BADD743FA75E8481FC208223AA8C2E62939AFF20405D2B839DE844'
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
