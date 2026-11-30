# Protokol Mode Remote (firmware ≥ 0.11.0)

Pilih mode di robot: tahan **PB1 + PB2** 1 detik → PB1 geser → PB2 pilih
(`OFF` / `BLUETOOTH` / `WIFI`). Mode tersimpan di NVS (namespace `remote`).

Setiap perintah jalan berlaku **300 ms** (`REMOTE_CMD_TIMEOUT_MS`), jadi remote
harus mengirim ulang ±20×/detik. Perintah ditolak saat program blok berjalan,
kalibrasi, atau update firmware. Kecepatan dibatasi `REMOTE_MAX_SPEED_PCT` (80%).

## Bluetooth LE

| Item | UUID | Sifat |
|---|---|---|
| Service | `6e400001-b5a3-f393-e0a9-e50e24dcca9e` | |
| Drive | `6e400002-b5a3-f393-e0a9-e50e24dcca9e` | write / write-no-response |
| Status | `6e400003-b5a3-f393-e0a9-e50e24dcca9e` | read / notify, 2 Hz |

Nama perangkat: `BYR-<4 hex terakhir hostname>`, contoh `BYR-bf68`.

Paket Drive (4 byte): `[x int8 -100..100] [y int8 -100..100] [speed uint8 0..100] [flags]`
— `x` belok (+ kanan), `y` maju (+ maju), `flags` bit0 = STOP darurat.

Status: teks `"<baterai>V|<mode>|L<kiri> R<kanan>"`, contoh `3.95V|REMOTE|L40 R40`.

## WiFi (WebSocket `ws://<IP>/ws`)

```json
{"cmd":"remote_mode","mode":"wifi"}          // off | ble | wifi
{"cmd":"remote_status"}                       // -> remote, ble_name, ble_connected
{"cmd":"drive","x":0,"y":80,"speed":60}       // tidak dibalas kecuali ada "id" / error
{"cmd":"stop"}                                // E-stop
```

Pesan `hello` dari robot berisi `"remote":{"mode":"wifi","ble_name":"BYR-bf68"}`.
Halaman remote juga disajikan robot di `http://<IP>/remote`.
