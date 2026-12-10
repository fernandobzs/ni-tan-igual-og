@echo off
rem Abre Ni tan igual con impresion automatica (sin ventana de imprimir).
rem Este archivo tiene que estar en la misma carpeta que index.html

set "CHROME=C:\Program Files\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" (
  echo No encontre Google Chrome. Instala Chrome o avisa.
  pause
  exit /b
)

set "CARPETA=%~dp0"
set "CARPETA=%CARPETA:\=/%"
set "JUEGO=file:///%CARPETA%index.html"

echo.
echo  Se va a cerrar Chrome para abrirlo en modo impresion automatica.
echo  Guarda lo que tengas abierto en Chrome y aprieta una tecla.
echo.
pause >nul
taskkill /IM chrome.exe /F >nul 2>&1
timeout /t 2 /nobreak >nul

set "OPCIONES=--kiosk-printing --disable-background-timer-throttling --disable-renderer-backgrounding --disable-backgrounding-occluded-windows"
start "" "%CHROME%" %OPCIONES% --new-window "%JUEGO%?lado=A&imprimir"
timeout /t 3 /nobreak >nul
start "" "%CHROME%" %OPCIONES% --new-window "%JUEGO%?lado=B"
