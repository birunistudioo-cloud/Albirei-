@echo off
setlocal
cd /d "%~dp0"

set "GIT=git"
where git >nul 2>&1 || set "GIT=%ProgramFiles%\Git\cmd\git.exe"

echo.
echo ================================
echo   Update website AlbiRei
echo ================================
echo.

if not exist "%GIT%" if "%GIT%" neq "git" (
  echo Git tidak ditemukan. Install ulang Git lalu coba lagi.
  echo.
  pause
  exit /b 1
)

"%GIT%" add -A
if errorlevel 1 goto fail

"%GIT%" diff --cached --quiet
if not errorlevel 1 (
  echo Tidak ada perubahan. Website sudah paling baru.
  echo.
  pause
  exit /b 0
)

echo File yang berubah:
echo.
"%GIT%" diff --cached --name-status
echo.

set "MSG="
set /p "MSG=Keterangan perubahan (langsung Enter kalau mau dilewat): "
if not defined MSG set "MSG=Update website"

echo.
"%GIT%" commit -m "%MSG%"
if errorlevel 1 goto fail

echo.
echo Mengirim ke GitHub, tunggu sebentar...
echo.
"%GIT%" push
if errorlevel 1 goto fail

echo.
echo ================================
echo   BERHASIL
echo ================================
echo.
echo Website akan ikut berubah dalam 1-2 menit:
echo   https://albirei.com
echo.
echo Kalau masih tampil versi lama, tekan Ctrl+F5 di browser.
echo.
pause
exit /b 0

:fail
echo.
echo ================================
echo   GAGAL
echo ================================
echo.
echo Perubahan TIDAK terkirim. Baca pesan error di atas.
echo Kalau diminta login GitHub, jalankan: gh auth login
echo.
pause
exit /b 1
