# Salin firmware hasil build PlatformIO ke web workshop + update versi di manifest.
# Jalankan dari folder web ini (workshop-web) setelah:  pio run -e esp32dev
#   powershell -ExecutionPolicy Bypass -File tools\update-firmware.ps1
param([string]$Project = "..")

$build = Join-Path $Project ".pio\build\esp32dev"
$cfg   = Join-Path $Project "src\config.h"
if (-not (Test-Path "$build\firmware.factory.bin")) { Write-Error "Belum ada build. Jalankan: pio run -e esp32dev"; exit 1 }

$ver = (Select-String -Path $cfg -Pattern 'FIRMWARE_VERSION\[\]\s*=\s*"([^"]+)"').Matches[0].Groups[1].Value
Copy-Item "$build\firmware.factory.bin" "firmware\byr-lf-factory.bin" -Force
Copy-Item "$build\firmware.bin"         "firmware\byr-lf-ota.bin"     -Force

$m = Get-Content "firmware\manifest.json" -Raw | ConvertFrom-Json
$m.version = $ver
$m | ConvertTo-Json -Depth 6 | Set-Content "firmware\manifest.json" -Encoding UTF8
Write-Host "Firmware $ver disalin ke firmware\. Commit & push untuk update web."
