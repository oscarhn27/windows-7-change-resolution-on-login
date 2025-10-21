@echo off
rem Esperar para garantizar que el escritorio y drivers estén listos
timeout /T 2 /NOBREAK >nul

set LOG=%TEMP%\set-resolution.log
echo %DATE% %TIME% - Iniciando >> "%LOG%"

rem Ejecutar el comando que cambia la resolución — sustituir ruta/archivo según tu caso
"%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\Qres.exe" /x:1280 >> "%LOG%" 2>&1
echo %DATE% %TIME% - Fin - ExitCode %ERRORLEVEL% >> "%LOG%"