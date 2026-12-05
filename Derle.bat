@echo off
chcp 65001 >nul
title 3B Parkur - Program olusturucu
cd /d "%~dp0"
if not exist "package.json" (
  echo.
  echo package.json bulunamadi. Zip dosyasini once normal bir klasore cikarin ^(zip icinden calistirmayin^).
  echo Bu dosyayi yonetici olarak da calistirmayin.
  pause
  exit /b 1
)
echo 3B Parkur programi olusturuluyor, bu islem birkac dakika surebilir...
echo Klasor: %cd%
where node >nul 2>nul
if errorlevel 1 (
  echo.
  echo Node.js bulunamadi. Lutfen https://nodejs.org adresinden LTS surumunu kur, sonra tekrar calistir.
  pause
  exit /b 1
)
if exist "dist" rmdir /s /q "dist"
call npm install
if errorlevel 1 ( echo Kurulum hatasi. & pause & exit /b 1 )
call npm run dist
if errorlevel 1 ( echo Derleme hatasi. & pause & exit /b 1 )
echo.
echo Bitti! "dist" klasorundeki "3B Parkur" dosyasi programin kendisi.
if exist "dist" start "" "dist"
pause
