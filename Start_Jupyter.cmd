@echo off
setlocal
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
    echo Please follow the setup instructions in README.md first.
    pause
    exit /b 1
)
set "PATH=%CD%\.venv\Scripts;%PATH%"
".venv\Scripts\python.exe" -m jupyterlab risk_aware_delivery_optimization.ipynb
if errorlevel 1 pause

