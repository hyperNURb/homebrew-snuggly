cask "snuggly" do
  version "1.4.4"
  sha256 "46bc794d3274b4354f2be3a5714f0abb20d54fcfdcf1ea8cba24d1c805e5943e"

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
