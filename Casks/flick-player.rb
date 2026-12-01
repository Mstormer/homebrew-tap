cask "flick-player" do
  version "0.3.1"
  sha256 "98f2e305ebbc126e06fb342639a881c574db7b8b085f0990813272b6f6647506"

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
