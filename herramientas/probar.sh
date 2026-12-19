#!/usr/bin/env bash
# Pruebas en el PC: valida traduccion/es.json y la lógica del diccionario.
# Necesita haber compilado antes (./compilar.sh) y un JDK (JAVA_HOME).
set -euo pipefail
cd "$(dirname "$0")/.."

python3 herramientas/empaquetar.py traduccion/es.json

SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
ANDROID_JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
J="${JAVA_HOME:+$JAVA_HOME/bin/}"
mkdir -p build/test
"${J}javac" -nowarn -Xlint:-options -encoding UTF-8 --release 8 \
    -cp "build/classes:$ANDROID_JAR" -d build/test \
    plugin/src/test/java/es/atakes/plugin/DiccionarioTest.java
"${J}java" -cp "build/test:build/classes:$ANDROID_JAR" es.atakes.plugin.DiccionarioTest
