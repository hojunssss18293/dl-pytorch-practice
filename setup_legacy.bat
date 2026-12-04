@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ===== Legacy environment .venv39 (Python 3.9) for chap07 and chap12 =====
if exist .venv39\Scripts\python.exe goto have39
py -3.9 -m venv .venv39
if exist .venv39\Scripts\python.exe goto have39
echo Python 3.9 was not found. Trying uv, which downloads Python 3.9 for this user only...
if not exist .venv\Scripts\python.exe goto fail
.venv\Scripts\python.exe -m pip install uv
.venv\Scripts\python.exe -m uv venv --seed --python 3.9 .venv39
if not exist .venv39\Scripts\python.exe goto fail
:have39
.venv39\Scripts\python.exe -m pip install "pip<24.1" "setuptools<66" "wheel<0.40"
.venv39\Scripts\python.exe -m pip install -r requirements-legacy.txt
if errorlevel 1 goto fail
.venv39\Scripts\python.exe -m ipykernel install --user --name dl_torch39 --display-name "Python 3.9 (dl_torch39)"
echo.
echo ===== DONE. In PyCharm use .venv39 for chap07 and chap12 =====
pause
exit /b 0
:fail
echo.
echo ===== FAILED. Run setup.bat first, then take a screenshot of this window and send it. =====
pause
exit /b 1
