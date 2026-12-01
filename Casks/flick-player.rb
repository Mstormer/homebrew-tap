cask "flick-player" do
  version "0.3.0"
  sha256 "ab943ac45e929a0b4b19847f4127f8b8f5077b9acc823d5a6d18b07ac1ee8fe4"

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
