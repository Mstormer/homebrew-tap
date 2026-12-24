cask "ffwd" do
  version "0.6.7"
  sha256 "8c0738d7ce59b50e05b9d293c52a41ff86989c5f6927555241b0aacc3daa9748"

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
