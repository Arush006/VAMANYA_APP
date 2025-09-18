@echo off
echo ============================================
echo AyurSutra Flutter Project Setup Script
echo ============================================
echo.

echo Step 1: Checking Flutter installation...
flutter --version
if errorlevel 1 (
    echo ERROR: Flutter is not installed or not in PATH!
    echo Please install Flutter first: https://flutter.dev/docs/get-started/install/windows
    pause
    exit /b 1
)

echo.
echo Step 2: Getting dependencies...
flutter pub get
if errorlevel 1 (
    echo ERROR: Failed to get dependencies!
    pause
    exit /b 1
)

echo.
echo Step 3: Checking for connected devices...
flutter devices

echo.
echo Step 4: Running the app...
echo Make sure you have:
echo - Android emulator running, OR
echo - Physical device connected with USB debugging enabled
echo.
pause

flutter run

echo.
echo Setup complete! Your AyurSutra app should be running now.
pause