@echo off
cd /d "%~dp0"

echo Creation des pages...
python md2wiki.py .
if errorlevel 1 (
    echo.
    echo Erreur : md2wiki.py a echoue.
    pause
    exit /b 1
)

echo Generation de pages.json...
node generate-pages.js
if errorlevel 1 (
    echo.
    echo Erreur : generate-pages.js n'a pas pu s'executer.
    pause
    exit /b 1
)

echo.
echo Ouvrez http://localhost:8000
echo (Ctrl+C pour arreter le serveur)
echo.

python -m http.server 8000
pause