cask "snuggly" do
  version "1.4.3"
  sha256 "6c4004ff180bae6047e20f603679b100f91035b6e37c6a0cf6d9007ec8e7be24"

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
