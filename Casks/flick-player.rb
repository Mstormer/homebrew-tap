cask "flick-player" do
  version "0.2.11"
  sha256 "2b554b35a5ed2b48bb77d2db3d6a36da647b02cff1204ea6aca0f670e05a00ab"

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
