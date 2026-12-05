cask "flick-player" do
  version "0.4.1"
  sha256 "66d39be046b3763246997b58919d2ed513b822e478272d600acad53560f77875"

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
