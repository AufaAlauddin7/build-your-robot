# Tanam halaman remote (remote\index.html) ke firmware sebagai /remote.
# Jalankan setelah mengubah remote\index.html, lalu build ulang firmware.
#   powershell -ExecutionPolicy Bypass -File tools\sync-remote-page.ps1
param([string]$Project = "..")
$html = Get-Content "remote\index.html" -Raw
$out  = Join-Path $Project "src\web\remote_page.h"
$h = "#pragma once`n`n// Dibuat otomatis dari workshop-web/remote/index.html (tools/sync-remote-page.ps1).`n// Jangan edit manual. Disajikan di http://<IP robot>/remote`n`n#include <pgmspace.h>`n`nstatic const char REMOTE_HTML[] PROGMEM = R`"BYRHTML(" + $html + ")BYRHTML`";`n"
[IO.File]::WriteAllText((Join-Path (Resolve-Path $Project).Path "src\web\remote_page.h"), $h)
Write-Host "Ditulis: $out"
