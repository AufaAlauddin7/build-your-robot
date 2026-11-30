# Build Your Robot in a Day 2026 — Web Workshop

Web resmi workshop **UKM Robotika ITS × Kabinet Potentia** (GitHub Pages).

| Halaman | Isi |
|---|---|
| `index.html` | Beranda, spek robot, program, firmware, remote, unduhan |
| `program/lf-blockly.html` | Aplikasi LF Blockly (program blok + simulator), satu file |
| `firmware/` | Firmware ESP32 + `manifest.json` untuk flash dari browser (ESP Web Tools) |
| `remote/` | BYR Remote: joystick Bluetooth LE / WiFi (bisa diunduh sebagai satu file) |
| `downloads/` | Lintasan latihan (PDF, SVG) |
| `docs/remote.md` | Protokol mode remote (BLE & WebSocket) |

## Update firmware di web

1. Build firmware di proyek `MM_LF_Blockly_Intermediete`: `pio run -e esp32dev`
2. Dari folder web ini: `powershell -ExecutionPolicy Bypass -File tools\update-firmware.ps1`
3. Commit & push. Tombol **Install Firmware** langsung memakai versi baru.

## Halaman remote di robot (`http://<IP>/remote`)

Setelah mengubah `remote/index.html`, jalankan `tools\sync-remote-page.ps1`
(menulis `src/web/remote_page.h`), lalu build ulang firmware.

## Aktifkan GitHub Pages

Settings → Pages → Source: **Deploy from a branch** → Branch `main` / root → Save.
Web tampil di `https://<user>.github.io/<repo>/`.
