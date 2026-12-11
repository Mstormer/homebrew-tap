cask "ffwd" do
  version "0.4.12"
  sha256 "0df4ac5a1dc0f327a3a9833cea4dd0afa2900b0ddb44bec49ac97aec1e9bd71f"

  url "https://github.com/Mstormer/FFWD/releases/download/v#{version}/FFWD-#{version}.dmg"
  name "FFWD"
  desc "Fast video player"
  homepage "https://amplifyinteractions.com/ffwd/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "FFWD.app"

  zap trash: [
    "~/Library/Caches/com.amplifyinteractions.ffwd",
    "~/Library/Caches/com.amplifyinteractions.flick",
    "~/Library/Preferences/com.amplifyinteractions.ffwd.plist",
    "~/Library/Preferences/com.amplifyinteractions.flick.plist",
  ]
end
