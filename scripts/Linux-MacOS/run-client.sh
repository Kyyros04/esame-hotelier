#!/bin/bash
cd "$(dirname "$0")/../.."

if [ ! -d "bin" ]; then
    echo "Cartella bin non trovata. Esegui prima build.sh!"
    exit 1
fi

java -cp "bin:lib/gson-2.8.2.jar" ClientMain "$@"
