@echo off
cd /d "%~dp0\..\.."

if not exist bin (
    echo Cartella bin non trovata. Esegui prima build.bat!
    pause
    exit /b
)

java -cp "bin;lib/gson-2.8.2.jar" ClientMain %*
pause
