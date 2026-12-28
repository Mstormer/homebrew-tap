cask "docuria" do
  version "0.9.3,189"
  sha256 "c1bf2d021a9cc7b724323b5e8d8545706ec2b6ea258f758e596576e66986b724"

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
