
@echo off
cd /d "%~dp0"

echo Starting Mental Health Score Project...

start "Mental Health Backend" powershell -NoExit -Command "& '.\venv\Scripts\Activate.ps1'; python -m uvicorn main:app --reload"

timeout /t 3 /nobreak >nul

start "Mental Health Frontend" powershell -NoExit -Command "& '.\venv\Scripts\Activate.ps1'; python -m http.server 5500"

timeout /t 3 /nobreak >nul

start http://127.0.0.1:5500

echo Project started!
