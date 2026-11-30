cask "flick-player" do
  version "0.2.9"
  sha256 "531aa4d049291618b2d5feae6f302330a96a49bcca78f774f1e124e283498609"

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
