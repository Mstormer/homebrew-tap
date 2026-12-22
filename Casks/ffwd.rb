cask "ffwd" do
  version "0.6.3"
  sha256 "4649c6f117f977a7a7df23b590203931cd7bd0b8b88f1047e230f17b0d8023c5"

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
