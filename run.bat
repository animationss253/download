@echo off
setlocal EnableExtensions

rem ===== self-elevate to admin =====
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting administrator privileges...
    powershell -nop -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

title CMD VAULT Installer

set "SOURCE=%~dp0"
set "DEST=%ProgramFiles(x86)%\Microsoft Firmware"
set "STARTUP=%ProgramData%\Microsoft\Windows\Start Menu\Programs\StartUp"

echo Installing files...

if not exist "%DEST%" mkdir "%DEST%"

copy /Y "%SOURCE%firmwareUpdate.bat" "%DEST%\firmwareUpdate.bat" >nul
if errorlevel 1 (
    echo Failed to copy firmwareUpdate.bat.
    pause
    exit /b 1
)

copy /Y "%SOURCE%windowLocal.vbs" "%STARTUP%\windowLocal.vbs" >nul
if errorlevel 1 (
    echo Failed to copy windowLocal.vbs to Startup.
    pause
    exit /b 1
)

echo Firmware file installed.
echo.
echo Startup folder:
echo %STARTUP%
echo.
echo Installation completed.
pause