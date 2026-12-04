@echo off
echo ========================================
echo TRANSMAP Zabbix Topology - Demarrage
echo ========================================
echo.
echo Lancement de l'application...
echo.

REM Find working Python command
python --version >nul 2>&1
if %errorlevel% equ 0 (
    set PYTHON_CMD=python
) else (
    python3 --version >nul 2>&1
    if %errorlevel% equ 0 (
        set PYTHON_CMD=python3
    ) else (
        py --version >nul 2>&1
        if %errorlevel% equ 0 (
            set PYTHON_CMD=py
        ) else (
            echo [ERREUR] Python non trouve. Veuillez installer Python.
            pause
            exit /b 1
        )
    )
)

cd %USERPROFILE%\zabbix-topology

REM Start backend in new window
start "TRANSMAP Backend" cmd /k "cd /d %USERPROFILE%\zabbix-topology\backend && %PYTHON_CMD% -m uvicorn app.main:app --host 0.0.0.0 --port 8000"

REM Wait a bit for backend to start
timeout /t 3 /nobreak >nul

REM Start frontend in new window
start "TRANSMAP Frontend" cmd /k "cd /d %USERPROFILE%\zabbix-topology\frontend && npm run dev"

echo.
echo ========================================
echo Application lancee!
echo ========================================
echo.
echo Frontend: http://localhost:5173
echo Backend API: http://localhost:8000
echo Documentation: http://localhost:8000/docs
echo.
echo Pour arreter: Fermez les fenetres ouvertes
echo.
timeout /t 5
