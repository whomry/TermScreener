# TermScreener

# 🚀 Crypto Token Tracker (CLI)

Sebuah *script* Bash sederhana untuk melacak harga token *crypto* dan *memecoin* secara *real-time* langsung dari terminal Linux/macOS kamu. *Script* ini menggunakan [DexScreener API](https://dexscreener.com/) untuk mengambil data berdasarkan *Contract Address*.

## ✨ Fitur
- Melacak harga token secara *real-time* (USD dan Native token).
- Menampilkan persentase perubahan harga dalam 24 jam dengan indikator warna (Hijau untuk profit, Merah untuk minus).
- Menampilkan informasi *Chain*, DEX, Volume 24 jam, dan Fully Diluted Valuation (FDV).
- Ringan, cepat, dan berjalan 100% di terminal!

## 📦 Requirements (Package yang dibutuhkan)
Sebelum menjalankan *script* ini, pastikan sistem kamu sudah menginstal *package* berikut:
* `curl` : Untuk melakukan HTTP request ke API.
* `jq` : Untuk memproses data JSON di terminal.
* `bc` : Untuk kalkulasi angka desimal (warna indikator).

**Cara install package di Ubuntu/Debian:**
```bash
sudo apt update
sudo apt install curl jq bc
```

## Cara Pakai:
**Berikan Permission pada file script**
```bash
chmod +x termscreener.sh
```
**Jalankan Script dengan command:**
```bash
./termscreener.sh
```
**Catatan:** Gunakan *address* token yang valid agar tidak *error* contohnya `0xdAC17F958D2ee523a2206206994597C13D831ec7`


