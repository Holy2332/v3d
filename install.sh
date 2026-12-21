#!/bin/bash
# install.sh - installe v3d dans WSL/Linux.
# A lancer depuis WSL : bash install.sh
set -e

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN="$HERE/bin"

if [ ! -f "$BIN/v3d" ]; then
  echo "ERREUR : $BIN/v3d est absent. Lance ce script depuis le dossier du depot."
  exit 1
fi

install -m 755 "$BIN/v3d" /usr/local/bin/v3d

echo "installe :"
echo "  /usr/local/bin/v3d"
echo
v3d --version
