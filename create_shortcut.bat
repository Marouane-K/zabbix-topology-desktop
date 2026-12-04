@echo off
echo ========================================
echo TRANSMAP - Installation rapide
echo ========================================
echo.
echo Ce script va creer un raccourci sur votre bureau.
echo.

REM Vérifier si le script est lancé depuis le bon dossier
if not exist "TRANSMAP.exe" (
    echo [ERREUR] Veuillez lancer ce script depuis le dossier TRANSMAP
    echo.
    pause
    exit /b 1
)

REM Créer le raccourci sur le bureau
set DESKTOP=%USERPROFILE%\Desktop
set TARGET=%~dp0TRANSMAP.exe
set ICON=%~dp0logo.ico
set SHORTCUT=%DESKTOP%\TRANSMAP.lnk

echo Creation du raccourci sur le bureau...
powershell -Command "$ws = New-Object -ComObject WScript.Shell; $s = $ws.CreateShortcut('%SHORTCUT%'); $s.TargetPath = '%TARGET%'; $s.IconLocation = '%ICON%'; $s.Description = 'TRANSMAP Zabbix Topology - Visualisation de topologie reseau'; $s.Save()"

if %errorlevel% equ 0 (
    echo [OK] Raccourci cree avec succes !
    echo.
    echo Le raccourci a ete cree sur votre bureau.
    echo Vous pouvez maintenant:
    echo   1. Double-cliquer sur le raccourci du bureau
    echo   2. Ou directement sur TRANSMAP.exe
    echo.
) else (
    echo [ERREUR] Impossible de creer le raccourci.
    echo Vous pouvez toujours lancer l'application directement avec TRANSMAP.exe
)

echo.
pause
