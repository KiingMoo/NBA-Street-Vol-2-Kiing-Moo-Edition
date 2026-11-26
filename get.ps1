# Kiing's Court 2026 Remaster - one-line installer for Windows 10/11.
# Downloads the installer straight from this project's GitHub release. Files downloaded this way
# are not flagged by Windows, so there is no "Windows protected your PC" screen.
$ErrorActionPreference = "Stop"
$base = "https://github.com/KiingMoo/NBA-Street-Vol-2-Kiing-Moo-Edition/releases/latest/download"
$dest = Join-Path $env:USERPROFILE "KiingsCourt"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
$zip = Join-Path $dest "KiingsCourt-Windows.zip"
Write-Host "Downloading Kiing's Court for Windows (about 25 MB)..."
$ProgressPreference = "SilentlyContinue"
Invoke-WebRequest -Uri "$base/KiingsCourt-Windows.zip" -OutFile $zip
$out = Join-Path $dest "KiingsCourt-Windows"
if (Test-Path $out) { Remove-Item $out -Recurse -Force }
Expand-Archive -Path $zip -DestinationPath $out -Force
Remove-Item $zip -Force
$exe = Get-ChildItem -Path $out -Recurse -Filter "*Installer.exe" | Select-Object -First 1
Write-Host "Opening the installer..."
Start-Process -FilePath $exe.FullName
