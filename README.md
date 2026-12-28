# Print Halaman 1 PDF — Wrapper Aplikasi Standalone (Min. Windows 7 32-bit)

Wrapper desktop ini membungkus aplikasi web **Print Halaman 1 PDF** menjadi aplikasi Windows mandiri (`.exe`) yang **100% offline** dan kompatibel mulai dari **Windows 7 SP1 32-bit (`ia32`)** hingga Windows 10/11 (32-bit & 64-bit).

## Kenapa Memakai Electron 22.3.27?
- **Electron 22.3.27** (Chromium 108) adalah versi resmi terakhir yang mendukung penuh **Windows 7 32-bit** sekaligus mendukung seluruh fitur modern yang dipakai `pdf.min.js`, `pdf.worker.min.js`, dan `pdf-lib.min.js`.
- Aplikasi disajikan lewat server lokal internal (`127.0.0.1` dengan port acak) yang otomatis mati saat jendela ditutup, sehingga worker PDF.js (`HEAD`/`GET`) dan fitur cetak (`window.print()`) berjalan lancar tanpa kendala CORS `file://` dan tanpa butuh internet.
- Ikon aplikasi (`build/icon.ico` & `build/icon.png`) sudah dikonversi otomatis dari `logo-Print Halaman 1 PDF.jpg` dengan sudut membulat transparan.

---

## Cara Membuat File `.exe`

Pilih salah satu cara di bawah ini:

### Cara 1: Otomatis via GitHub Actions (Disarankan jika PC kamu Windows 7)
Kamu tidak perlu memasang Node.js di komputer Windows 7.
1. Buat repositori baru di GitHub (boleh Private atau Public).
2. Unggah **seluruh isi folder ini** (termasuk folder `.github`) ke repositori tersebut.
3. Buka tab **Actions** di GitHub → pilih workflow **Build Print Halaman 1 PDF (Win7 32-bit)** → klik **Run workflow** (atau otomatis jalan saat push ke `main`/`master`).
4. Setelah selesai (~2–3 menit), unduh hasil build di bagian **Artifacts** (`Print-Halaman-1-PDF-Win7-32bit`):
   - `Print-Halaman-1-PDF-Portable-Win7-32bit.exe` — langsung klik ganda, tidak perlu install.
   - `Print-Halaman-1-PDF-Setup-Win7-32bit.exe` — installer standar dengan shortcut Desktop & Start Menu.

### Cara 2: Build Lokal di PC Windows 10 / 11
1. Pastikan **Node.js 18 LTS** atau **20 LTS** sudah terpasang.
2. Klik ganda file **`build-win7-32bit.bat`** (atau jalankan `npm install` lalu `npm run build:win7` di Command Prompt).
3. File `.exe` (Portable & Setup 32-bit) akan muncul otomatis di folder `dist\`.

---

## Catatan untuk Komputer Windows 7 32-bit
- Pastikan Windows 7 sudah terpasang **Service Pack 1 (SP1)**.
- Jika muncul pesan galat `api-ms-win-core-...` saat membuka `.exe`, pasang update standar Microsoft **KB2533623** (atau **KB3063858**) untuk Windows 7 32-bit.
- Jika layar aplikasi terlihat putih/kosong pada komputer dengan kartu grafis (VGA) sangat lama, jalankan aplikasi dengan parameter tambahan:
  ```bat
  Print-Halaman-1-PDF-Portable-Win7-32bit.exe --disable-gpu
  ```
- Tekan tombol `Alt` di dalam aplikasi untuk menampilkan menu singkat (Cetak `Ctrl+P`, Zoom, Layar Penuh `F11`).
