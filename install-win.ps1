# Odigma Notes installer for Windows (x64).
$ErrorActionPreference = 'Stop'
$url = 'https://github.com/ram6363/odigma-notes-releases/releases/download/v0.6.3/OdigmaNotes-0.6.3-Windows-Setup.exe'
$sha = '87E9980D98D6367D6F981F66A8D877B0A32864BD715F331311A4E8F5483127C8'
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

  # The transcription and AI engines need Microsoft's Visual C++ runtime (MSVCP140.dll).
  $vc = Get-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\VisualStudio\14.0\VC\Runtimes\x64' -ErrorAction SilentlyContinue
  if (-not ($vc -and $vc.Installed -eq 1)) {
    Write-Host 'Installing the Microsoft Visual C++ runtime (one time)...'
    $vcExe = Join-Path $tmp 'vc_redist.x64.exe'
    Invoke-WebRequest -Uri 'https://aka.ms/vs/17/release/vc_redist.x64.exe' -OutFile $vcExe -UseBasicParsing
    $sig = Get-AuthenticodeSignature -LiteralPath $vcExe
    if ($sig.Status -ne 'Valid' -or $sig.SignerCertificate.Subject -notmatch 'Microsoft Corporation') {
      Remove-Item -LiteralPath $vcExe -Force -ErrorAction SilentlyContinue
      throw 'The Visual C++ runtime download was not signed by Microsoft. Install it from https://aka.ms/vs/17/release/vc_redist.x64.exe'
    }
    $v = Start-Process -FilePath $vcExe -ArgumentList '/install','/quiet','/norestart' -Wait -PassThru -Verb RunAs
    Remove-Item -LiteralPath $vcExe -Force -ErrorAction SilentlyContinue
    if ($v.ExitCode -notin 0, 1638, 3010) { throw "The Visual C++ runtime did not install (code $($v.ExitCode))." }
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
