cask "ffwd" do
  version "0.6.11"
  sha256 "3517ec4c9971394c029b21003552f44ee7934f57ae2e99a02bbdeca4dd04c0a6"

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
