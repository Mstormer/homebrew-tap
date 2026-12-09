cask "flick-player" do
  version "0.4.7"
  sha256 "621ce86d1a14fcd9fb2871d3f1c7542ecf29b593ac2ea69484865ba8b641c0df"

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
