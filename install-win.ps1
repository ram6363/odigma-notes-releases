# Odigma Notes installer for Windows (x64).
$ErrorActionPreference = 'Stop'
$url = 'https://github.com/ram6363/odigma-notes-releases/releases/download/v0.6.0/OdigmaNotes-0.6.0-Windows-Setup.exe'
$sha = '2B41EF8E844223D5DF6A1435B10DFE0731C0CAEADDFE34AC8E90BAC71350173A'
# Long form of the temp folder: $env:TEMP can be an 8.3 short name (C:\Users\RAHULR~1\...).
$tmp = (Get-Item -LiteralPath $env:TEMP).FullName
$exe = Join-Path $tmp ('OdigmaNotes-Setup-' + [guid]::NewGuid().ToString('N') + '.exe')

function Cleanup { if (Test-Path -LiteralPath $exe) { Remove-Item -LiteralPath $exe -Force -ErrorAction SilentlyContinue } }

try {
  Write-Host 'Downloading Odigma Notes...'
  $ProgressPreference = 'SilentlyContinue'
  Invoke-WebRequest -Uri $url -OutFile $exe -UseBasicParsing

  if (-not (Test-Path -LiteralPath $exe)) {
    throw 'Windows Defender removed the downloaded installer. Allow it in Windows Security > Virus & threat protection > Protection history, then run this command again.'
  }
  if ((Get-FileHash -LiteralPath $exe -Algorithm SHA256).Hash -ne $sha) {
    throw 'Download check failed (SHA-256 mismatch). Nothing was installed.'
  }

  Write-Host 'Installing...'
  $p = Start-Process -FilePath $exe -ArgumentList '/S' -Wait -PassThru
  if ($p.ExitCode -ne 0) { throw "The installer stopped with code $($p.ExitCode). Nothing was changed." }
}
catch {
  Cleanup
  Write-Host ''
  Write-Host ('Odigma Notes was not installed: ' + $_.Exception.Message) -ForegroundColor Yellow
  return
}
Cleanup

# Find the installed app (per-user install) and open it.
$app = Get-ChildItem -Path (Join-Path $env:LOCALAPPDATA 'Odigma Notes') -Filter '*.exe' -ErrorAction SilentlyContinue |
  Where-Object { $_.Name -notmatch 'uninstall|ffmpeg|llama' } | Select-Object -First 1
$lnk = Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs\Odigma Notes.lnk'
if ($app) { Start-Process -FilePath $app.FullName } elseif (Test-Path -LiteralPath $lnk) { Start-Process -FilePath $lnk }
Write-Host 'Done. Odigma Notes is installed and in the Start menu.' -ForegroundColor Green
