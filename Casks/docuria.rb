cask "docuria" do
  version "0.9.4,195"
  sha256 "342243238bafd92def3c9b1942c36d1d048ab0bdab443976a3dd1751dda12156"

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
