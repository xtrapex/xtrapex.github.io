@echo off
setlocal
set "SITE=%~dp0"
if not exist "%SITE%original\_framework\dotnet.js" set "SITE=%~dp0..\site\xtrapex\"
if not exist "%SITE%original\_framework\dotnet.js" (
    echo Masold ezt a CMD fajlt a kibontott weboldal index.html fajlja melle.
    pause
    exit /b 1
)

set "AUTO_OPEN=1"
if /i "%~1"=="--no-open" set "AUTO_OPEN=0"
set "SERVE=from functools import partial; from http.server import ThreadingHTTPServer,SimpleHTTPRequestHandler; import sys,webbrowser; server=ThreadingHTTPServer(('127.0.0.1',8194),partial(SimpleHTTPRequestHandler,directory=sys.argv[1])); url='http://127.0.0.1:8194/original/index.html'; print('Jatek: '+url,flush=True); print('A helyi szerver leallitasahoz zard be ezt az ablakot.',flush=True); sys.argv[2]=='1' and webbrowser.open(url); server.serve_forever()"
set "SITE_ARGUMENT=%SITE%."
py -3 --version >nul 2>nul
if not errorlevel 1 (
    py -3 -c "%SERVE%" "%SITE_ARGUMENT%" "%AUTO_OPEN%"
    exit /b
)
if exist "%USERPROFILE%\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe" (
    "%USERPROFILE%\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe" -c "%SERVE%" "%SITE_ARGUMENT%" "%AUTO_OPEN%"
    exit /b
)
python --version >nul 2>nul
if not errorlevel 1 (
    python -c "%SERVE%" "%SITE_ARGUMENT%" "%AUTO_OPEN%"
    exit /b
)
echo A helyi inditashoz Python 3 szukseges.
pause
exit /b 1
