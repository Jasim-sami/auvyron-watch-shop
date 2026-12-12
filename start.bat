@echo off
cd /d "%~dp0"
set PY=C:\Program Files\Python314\python.exe
if not exist "%PY%" set PY=python
echo Starting AUVYRON at http://localhost:8080 ...
start "AUVYRON Server" /min "%PY%" -m http.server 8080
timeout /t 3 /nobreak > nul
start http://localhost:8080
echo.
echo Server running in minimized window "AUVYRON Server".
echo Close that window to stop the site.