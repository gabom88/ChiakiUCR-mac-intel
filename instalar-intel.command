#!/bin/bash
# Instala Chiaki-UCR en un Mac con procesador Intel:
#   1. Descarga chiaki-ng 1.10.0 (última versión oficial para Intel) si no está instalado.
#   2. Compila Chiaki-UCR para x86_64 y lo copia a /Applications.
set -euo pipefail
cd "$(dirname "$0")"

CHIAKI_APP="/Applications/chiaki-ng.app"
CHIAKI_URL="https://github.com/chiaki-ng/chiaki-ng/releases/download/v1.10.0/chiaki-ng-macos_amd64-Release.dmg"
CHIAKI_SHA256="5611a01c2354f528b80651e428900c1233d3f6cd233ae90932589f20b8d10739"
UCR_APP="/Applications/Chiaki-UCR.app"

fail() { echo "❌ $*" >&2; exit 1; }

[ "$(uname -m)" = "x86_64" ] || fail "Este instalador es solo para Mac con Intel."

# Las librerías incluidas en chiaki-ng 1.10.0 para Intel están compiladas para macOS 15
MACOS_MAJOR="$(sw_vers -productVersion | cut -d. -f1)"
[ "$MACOS_MAJOR" -ge 15 ] || fail "chiaki-ng 1.10.0 para Intel necesita macOS 15 (Sequoia) o posterior. Tienes $(sw_vers -productVersion)."

if ! xcode-select -p >/dev/null 2>&1; then
    xcode-select --install || true
    fail "Faltan las herramientas de Apple. Acepta la ventana de instalación y, cuando termine, ejecuta esto otra vez."
fi

if [ -d "$CHIAKI_APP" ]; then
    lipo -archs "$CHIAKI_APP/Contents/MacOS/chiaki" | grep -qw x86_64 ||
        fail "El chiaki-ng instalado es solo para Apple Silicon. Mueve $CHIAKI_APP a la Papelera y ejecuta esto otra vez."
    echo "✅ chiaki-ng para Intel ya está instalado."
else
    TMP="$(mktemp -d)"
    trap 'hdiutil detach "$TMP/mnt" -quiet 2>/dev/null || true; rm -f "$TMP/chiaki.dmg"' EXIT
    echo "⬇️  Descargando chiaki-ng 1.10.0 para Intel (200 MB)..."
    curl -fL --progress-bar -o "$TMP/chiaki.dmg" "$CHIAKI_URL"
    echo "$CHIAKI_SHA256  $TMP/chiaki.dmg" | shasum -a 256 -c - >/dev/null || fail "La descarga no coincide con la versión oficial esperada."
    mkdir "$TMP/mnt"
    hdiutil attach "$TMP/chiaki.dmg" -mountpoint "$TMP/mnt" -nobrowse -readonly -quiet
    ditto "$TMP/mnt/chiaki-ng.app" "$CHIAKI_APP"
    echo "✅ chiaki-ng instalado."
fi

echo "🔨 Compilando Chiaki-UCR para Intel..."
make clean >/dev/null
make ARCHS=x86_64
rm -rf "$UCR_APP"
ditto Chiaki-UCR.app "$UCR_APP"

echo "✅ Listo. Abriendo $UCR_APP"
open "$UCR_APP"
