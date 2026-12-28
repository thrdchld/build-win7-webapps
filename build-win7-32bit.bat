@echo off
setlocal
title Build Print Halaman 1 PDF (Windows 7 32-bit)

where node >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Node.js belum terpasang.
  echo Silakan pasang Node.js 18 LTS atau 20 LTS di PC Windows 10/11, lalu jalankan ulang file ini.
  echo Atau gunakan GitHub Actions ^(lihat README.md^) jika hanya memakai PC Windows 7.
  pause
  exit /b 1
)

echo ==================================================
echo  Memasang dependensi ^(Electron 22.3.27 - Win7 32-bit^)
echo ==================================================
call npm install
if errorlevel 1 (
  echo [ERROR] Gagal memasang dependensi npm.
  pause
  exit /b 1
)

echo.
echo ==================================================
echo  Membangun file .exe ^(Portable ^& Setup ia32^)
echo ==================================================
call npm run build:win7
if errorlevel 1 (
  echo [ERROR] Build gagal. Periksa pesan galat di atas.
  pause
  exit /b 1
)

echo.
echo ==================================================
echo  SELESAI! File .exe tersedia di folder dist\
echo ==================================================
if exist dist explorer dist
pause
