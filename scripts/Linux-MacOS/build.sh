#!/bin/bash
cd "$(dirname "$0")/../.."

if [ ! -f "lib/gson-2.8.2.jar" ]; then
    echo "[ERRORE] Libreria gson-2.8.2.jar non trovata nella cartella lib/"
    echo "Scaricala da: https://mvnrepository.com/artifact/com.google.code.gson/gson/2.8.2"
    echo "e posizionala dentro la cartella lib/ prima di compilare."
    exit 1
fi

mkdir -p bin
javac -d bin -cp "lib/gson-2.8.2.jar" src/*.java

if [ $? -eq 0 ]; then
    echo "Compilazione completata nella cartella bin!"
else
    echo "[ERRORE] Compilazione fallita!"
    exit 1
fi
