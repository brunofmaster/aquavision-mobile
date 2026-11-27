@echo off
cd /d "%~dp0"
where py >nul 2>nul
if errorlevel 1 (
  echo Python non detecte. Installer Python 3 puis relancer.
  pause
  exit /b 1
)
echo Ouvrir http://localhost:8765 dans Chrome ou Edge.
echo Pour arreter : Ctrl+C.
py -m http.server 8765 --bind 127.0.0.1
pause
