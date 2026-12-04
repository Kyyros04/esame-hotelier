@echo off
cd /d "%~dp0\..\.."

if not exist "lib\gson-2.8.2.jar" (
    echo [ERRORE] Libreria gson-2.8.2.jar non trovata nella cartella lib\
    echo Scaricala da: https://mvnrepository.com/artifact/com.google.code.gson/gson/2.8.2
    echo e posizionala dentro la cartella lib\ prima di compilare.
    pause
    exit /b 1
)

if not exist bin mkdir bin
javac -d bin -cp "lib/gson-2.8.2.jar" src/*.java

if %errorlevel% neq 0 (
    echo [ERRORE] Compilazione fallita!
    pause
    exit /b 1
)

echo Compilazione completata nella cartella bin!
pause
