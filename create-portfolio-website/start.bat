@echo off
setlocal EnableExtensions
title create portfolio website launcher
cd /d "%~dp0"
echo.
echo   create portfolio website
echo   ------------------------------------------------
echo.
where python >nul 2>nul || (echo [!] Python 3 is not installed. Get it from https://www.python.org & pause & exit /b 1)
echo [1/2] Installing dependencies (only the first run takes a while)...
pushd "%~dp0."
popd
echo.
echo [2/2] Starting the services in their own windows...
start "Website" /D "%~dp0." cmd /k "set PORT=8080 & $PY -m http.server 8080 --bind 0.0.0.0 --directory ."
echo.
echo Done. Use the URLs in the new windows (see README.md). You can close this window.
