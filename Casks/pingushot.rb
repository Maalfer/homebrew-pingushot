cask "pingushot" do
  arch arm: "arm64", intel: "x64"

  version "0.2.1796640627"
  sha256 arm:   "66f3141eb520b5f8329d413f40ab053e8c939bab2713d06f8d8a132e992cc6f6",
         intel: "67ebe57dd9e0c0d0db22d1cdc8ca887869148ef61c168c3810eddfdf7150674f"

  url "https://github.com/Maalfer/pingushot/releases/download/v#{version}/pingushot_#{version}_mac_#{arch}.dmg"
  name "Pingushot"
  desc "Screenshot capture tool in the style of Flameshot"
  homepage "https://github.com/Maalfer/pingushot"

  livecheck do
    url :url
    strategy :github_latest do |json|
      json["tag_name"]&.sub(/\Av/, "")
    end
  end

  app "Pingushot.app"

  # La app va sin firma de desarrollador de Apple: con cuarentena puesta, el
  # DMG actual (firmado solo por el linker) muere con SIGKILL al arrancar.
  # Quitamos la cuarentena para que la instalación de brew arranque sin fricción.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Pingushot.app"]
  end

  zap trash: [
    "~/Library/Preferences/io.github.maalfer.pingushot.plist",
    "~/Library/Saved Application State/io.github.maalfer.pingushot.savedState",
  ]
end
