cask "docuria" do
  version "0.7,103"
  sha256 "ccc39b0260922e7180349ec40bb1f68b48bc533deb9bce1879b4ced1e4fbd8dd"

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
