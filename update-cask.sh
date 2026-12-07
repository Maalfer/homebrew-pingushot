#!/usr/bin/env bash
# Actualiza Casks/pingushot.rb a la última release publicada en GitHub y
# empuja el tap. Los SHA256 se toman del campo «digest» de la API (que
# GitHub calcula al subir cada asset), así que no hay que descargar nada.
#
# Uso:
#   ./update-cask.sh            → última release publicada
#   ./update-cask.sh 0.2.12345  → una versión concreta
set -euo pipefail
cd "$(dirname "$0")"

REPO="Maalfer/pingushot"
VERSION="${1:-$(gh release view --repo "$REPO" --json tagName --jq '.tagName' | sed 's/^v//')}"
TAG="v${VERSION}"

echo "==> Actualizando el cask a ${VERSION}"

ASSETS="$(gh release view "$TAG" --repo "$REPO" --json assets)"
ARM="$(echo "$ASSETS" | jq -r '.assets[] | select(.name | endswith("mac_arm64.dmg")) | .digest')"
X64="$(echo "$ASSETS" | jq -r '.assets[] | select(.name | endswith("mac_x64.dmg")) | .digest')"
ARM="${ARM#sha256:}"
X64="${X64#sha256:}"

if [ -z "$ARM" ] || [ -z "$X64" ]; then
  echo "ERROR: ${TAG} aún no tiene los dos DMG (arm64 y x64). Espera a que el workflow termine." >&2
  exit 1
fi

perl -pi -E "s/^  version \".*\"/  version \"${VERSION}\"/" Casks/pingushot.rb
perl -pi -E "s/^  sha256 arm:.*/  sha256 arm:   \"${ARM}\",/" Casks/pingushot.rb
perl -pi -E "s/^         intel:.*/         intel: \"${X64}\"/" Casks/pingushot.rb

grep -q "version \"${VERSION}\"" Casks/pingushot.rb || { echo "ERROR: la versión no quedó en el cask" >&2; exit 1; }
grep -q "$ARM" Casks/pingushot.rb || { echo "ERROR: el sha256 arm no quedó en el cask" >&2; exit 1; }

git add Casks/pingushot.rb
git commit -m "Cask pingushot ${VERSION}"
git push origin master

echo "==> Cask actualizado a ${VERSION} y publicado en el tap."
echo "    En los Macs: brew update && brew upgrade maalfer/pingushot/pingushot"
