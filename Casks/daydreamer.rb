cask "daydreamer" do
  version "2.0.1"
  sha256 "0091da945728d7bb5507b23f7719107492204781a349c02fd6516a8f0798ef56"

  url "https://github.com/lzhgus/daydreamer/releases/download/v#{version}/Daydreamer-#{version}.dmg"
  name "Daydreamer"
  desc "Eye-care breaks and focus suite"
  homepage "https://github.com/lzhgus/daydreamer"

  livecheck do
    url "https://lzhgus.github.io/daydreamer/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Daydreamer.app"

  uninstall quit: "com.awesomemacapp.daydreamer"

  zap trash: [
    "~/Library/Application Support/Daydreamer",
    "~/Library/Caches/com.awesomemacapp.daydreamer",
    "~/Library/HTTPStorages/com.awesomemacapp.daydreamer",
    "~/Library/Preferences/com.awesomemacapp.daydreamer.plist",
  ]
end
