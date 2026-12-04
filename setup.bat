@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ===== [1/5] Create virtual environment .venv =====
if exist .venv\Scripts\python.exe goto have_venv
py -3.12 -m venv .venv
if exist .venv\Scripts\python.exe goto have_venv
python -m venv .venv
if exist .venv\Scripts\python.exe goto have_venv
"%LOCALAPPDATA%\Programs\Python\Python312\python.exe" -m venv .venv
if not exist .venv\Scripts\python.exe goto fail
:have_venv
echo ===== [2/5] Upgrade pip =====
.venv\Scripts\python.exe -m pip install --upgrade pip
echo ===== [3/5] Install core packages (takes a few minutes) =====
.venv\Scripts\python.exe -m pip install -r requirements.txt
if errorlevel 1 goto fail
.venv\Scripts\python.exe -m pip install kmeans-pytorch
echo ===== [4/5] konlpy for chap09 (ok if it fails) =====
.venv\Scripts\python.exe -m pip install konlpy
echo ===== [5/5] Jupyter kernel, NLTK data, UTF-8 mode =====
.venv\Scripts\python.exe -m ipykernel install --user --name dl_torch --display-name "Python (dl_torch)"
.venv\Scripts\python.exe -c "import nltk; [nltk.download(x) for x in ('punkt','punkt_tab','stopwords','wordnet','averaged_perceptron_tagger','averaged_perceptron_tagger_eng')]"
setx PYTHONUTF8 1
echo.
echo ===== DONE. Close PyCharm completely and open it again. =====
pause
exit /b 0
:fail
echo.
echo ===== FAILED. Take a screenshot of this window and send it. =====
pause
exit /b 1
