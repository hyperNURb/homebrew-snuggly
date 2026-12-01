cask "snuggly" do
  version "1.4.2"
  sha256 "2c45c3507b83b8cc032b44ec00dbb3b8e1730871bebce191eb75f8c237fcb10f"

  url "https://snuggly.uikraft.com/Snuggly-#{version}.zip"
  name "Snuggly"
  desc "Clipboard manager that pastes clean and keeps history private"
  homepage "https://snuggly.uikraft.com/"

  livecheck do
    url "https://snuggly.uikraft.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Snuggly.app"

  uninstall quit: "com.snuggly.Snuggly"

  zap trash: [
    "~/Library/Application Support/com.snuggly.Snuggly",
    "~/Library/Application Support/Snuggly",
    "~/Library/Caches/com.snuggly.Snuggly",
    "~/Library/HTTPStorages/com.snuggly.Snuggly",
    "~/Library/Preferences/com.snuggly.Snuggly.plist",
  ]
end
