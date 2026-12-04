@echo off
echo ========================================
echo TRANSMAP - Build Desktop Application
echo ========================================
echo.

REM Check Python
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERREUR] Python non trouve.
    pause
    exit /b 1
)

echo [1/5] Building frontend...
cd frontend
call npm install
call npm run build
if %errorlevel% neq 0 (
    echo [ERREUR] Frontend build failed.
    pause
    exit /b 1
)
cd ..
echo [OK] Frontend built.
echo.

echo [2/5] Installing PyInstaller...
cd backend
python -m pip install pyinstaller
if %errorlevel% neq 0 (
    echo [ERREUR] PyInstaller installation failed.
    pause
    exit /b 1
)
echo [OK] PyInstaller installed.
echo.

echo [3/5] Building executable with PyInstaller...
python -m PyInstaller transmap.spec
if %errorlevel% neq 0 (
    echo [ERREUR] PyInstaller build failed.
    pause
    exit /b 1
)
echo [OK] Executable built.
echo.

echo [4/5] Creating icons...
cd ..
python convert_icon.py
if %errorlevel% neq 0 (
    echo [WARNING] Icon creation failed, continuing without custom icons.
) else (
    echo [OK] Icons created.
    Copy-Item logo.ico backend\dist\TRANSMAP\logo.ico
)
echo.

echo [5/5] Building installer with Inno Setup...
if exist "C:\InnoSetup\ISCC.exe" (
    "C:\InnoSetup\ISCC.exe" transmap_setup.iss
    if %errorlevel% neq 0 (
        echo [ERREUR] Inno Setup build failed.
        pause
        exit /b 1
    )
    echo [OK] Installer built.
) else (
    echo [WARNING] Inno Setup not found at C:\InnoSetup\ISCC.exe
    echo [INFO] Skipping installer build.
    echo [INFO] Install Inno Setup with: winget install --id JRSoftware.InnoSetup
)
echo.

echo ========================================
echo Build completed successfully!
echo ========================================
echo.
echo Outputs:
echo   - Executable: backend\dist\TRANSMAP\TRANSMAP.exe
echo   - Installer: TRANSMAP-Setup.exe (if Inno Setup is installed)
echo.
echo To run the application:
echo   1. Run TRANSMAP-Setup.exe (recommended)
echo   2. Or double-click: backend\dist\TRANSMAP\TRANSMAP.exe
echo.
echo To distribute:
echo   - Share TRANSMAP-Setup.exe (~50 MB)
echo   - Users can install and uninstall cleanly
echo.
pause
