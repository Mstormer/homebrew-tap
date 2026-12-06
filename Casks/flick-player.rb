cask "flick-player" do
  version "0.4.3"
  sha256 "921ed390f5bc1dc648c1347d8f7d463e4b2c9bc1172a4da42e2ba03323f1efff"

  url "https://github.com/Mstormer/Flick/releases/download/v#{version}/Flick-#{version}.dmg"
  name "Flick"
  desc "Fast video player"
  homepage "https://github.com/Mstormer/Flick"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Flick.app"

  zap trash: [
    "~/Library/Caches/com.amplifyinteractions.flick",
    "~/Library/Preferences/com.amplifyinteractions.flick.plist",
  ]
end
