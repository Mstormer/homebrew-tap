cask "docuria" do
  version "0.9.4,196"
  sha256 "777cc9c6cfedc0c30dc00bb0302d7dfc952b0d4ccf952aab3bb8cdbee0f3c9f8"

  url "https://updates.docuria.app/Docuria-#{version.csv.first}-Build-#{version.csv.second}.dmg"
  name "Docuria"
  desc "Read, annotate, compare and search documents"
  homepage "https://docuria.app/"

  livecheck do
    url "https://updates.docuria.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Docuria.app"

  zap trash: [
    "~/Library/Caches/com.amplifyinteractions.docuria",
    "~/Library/Preferences/com.amplifyinteractions.docuria.plist",
  ]
end
