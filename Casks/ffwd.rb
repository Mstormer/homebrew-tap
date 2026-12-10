cask "ffwd" do
  version "0.4.8"
  sha256 "f835347c74dd8bc54d733faaced55938ec2fdcf4788fdc0e23e26bd8e5c62c5e"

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
