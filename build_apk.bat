@echo off
taskkill /F /IM java.exe >nul 2>&1
cd /d "%~dp0"
call flutter clean
call flutter pub get
call flutter build apk --release
echo.
echo APK ada di: build\app\outputs\flutter-apk\app-release.apk
pause
