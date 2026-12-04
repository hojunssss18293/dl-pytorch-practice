@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ===== Portable Java 17 (for konlpy in chap09), installed inside this folder =====
if exist .jdk17\bin\java.exe goto have
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -Uri 'https://api.adoptium.net/v3/binary/latest/17/ga/windows/x64/jdk/hotspot/normal/eclipse' -OutFile jdk17.zip"
if not exist jdk17.zip goto fail
powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -Path jdk17.zip -DestinationPath .jdk17_tmp -Force; Get-ChildItem .jdk17_tmp | Select-Object -First 1 | Move-Item -Destination .jdk17; Remove-Item .jdk17_tmp -Recurse -Force"
del jdk17.zip
:have
if not exist .jdk17\bin\java.exe goto fail
setx JAVA_HOME "%CD%\.jdk17"
.jdk17\bin\java.exe -version
echo.
echo ===== DONE. Close PyCharm completely and open it again. =====
pause
exit /b 0
:fail
echo.
echo ===== FAILED. Take a screenshot of this window and send it. =====
pause
exit /b 1
