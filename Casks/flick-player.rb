cask "flick-player" do
  version "0.2.10"
  sha256 "8e1d3955648a5909244ea7641810e2cc7b927a06e350f7b01acc69c74e6cc1d5"

  url "https://github.com/Mstormer/Flick/releases/download/v#{version}/Flick-#{version}.dmg"
  name "Flick"
  desc "Fast video player"
  homepage "https://github.com/Mstormer/Flick"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Flick.app"

  zap trash: [
    "~/Library/Preferences/com.amplifyinteractions.flick.plist",
    "~/Library/Caches/com.amplifyinteractions.flick",
  ]
end
