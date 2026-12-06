#!/bin/sh
# Copie le jeu web (index.html + sons) dans l'app iOS. À relancer après chaque changement du jeu.
set -e
HERE="$(cd "$(dirname "$0")" && pwd)"
W="$HERE/MemoryQuiParle/Web"
rm -rf "$W"; mkdir -p "$W/audio"
# Dans l'app : aucun appel réseau (catégorie Enfants) -> on retire la police Google, la police arrondie du système prend le relais.
grep -v 'fonts.googleapis.com\|fonts.gstatic.com' "$HERE/../index.html" > "$W/index.html"
cp "$HERE/../audio/"*.wav "$HERE/../audio/"*.json "$W/audio/"
echo "Jeu copié dans $W"
