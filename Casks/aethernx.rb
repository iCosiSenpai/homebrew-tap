cask "aethernx" do
  version "2.6.0"
  sha256 "24e8233d0e1ea1f7cf39de62ede9e3fd78f95571e409bd4dfa980b9edb7a913b"

  url "https://github.com/iCosiSenpai/AetherNX/releases/download/v#{version}/AetherNX-#{version}.dmg"
  name "AetherNX"
  desc "Makes native apps of your own Switch games"
  homepage "https://github.com/iCosiSenpai/AetherNX"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "AetherNX.app"

  uninstall quit: "io.github.icosisenpai.aethernx"

  # Never the games' saves: ~/Library/Application Support/AetherNX stays
  zap trash: [
    "~/Library/Caches/io.github.icosisenpai.aethernx",
    "~/Library/HTTPStorages/io.github.icosisenpai.aethernx",
    "~/Library/Preferences/io.github.icosisenpai.aethernx.plist",
    "~/Library/Saved Application State/io.github.icosisenpai.aethernx.savedState",
  ]
end
