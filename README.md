# homebrew-pingushot

Tap de Homebrew para [Pingushot](https://github.com/Maalfer/pingushot) — capturador de pantalla estilo Flameshot para macOS.

## Instalación

```bash
brew install maalfer/pingushot/pingushot
```

> La app no está firmada con una cuenta de desarrollador de Apple. La primera vez, ábrela con clic derecho → **Abrir** (o ejecuta `xattr -d com.apple.quarantine /Applications/Pingushot.app`). Pedirá el permiso de *Grabación de pantalla*.

## Actualización

El cask apunta a la última release publicada en GitHub. Para actualizar:

```bash
brew update && brew upgrade maalfer/pingushot/pingushot
```

(El `livecheck` del cask lee la release más reciente del repo automáticamente con `brew livecheck pingushot`.)

## Publicar una versión nueva

1. Ajusta `version` y los dos `sha256` (arm64 y x64) en `Casks/pingushot.rb` con los datos de la release.
2. Commit y push a `main` de este repo.
