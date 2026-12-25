cask "docuria" do
  version "0.9.3,175"
  sha256 "0d5a41a3ec64ab6b21014fb82d31cf6139115bdf57a3a4487527c46d8bc3a1ff"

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
