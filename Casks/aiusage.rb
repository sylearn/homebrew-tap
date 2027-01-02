cask "aiusage" do
  version "0.21.8"
  sha256 "d2dd5ce74447705a8d9dd28088c72b5ec86005050e778427a53990568e1346d6"

  url "https://github.com/sylearn/AIUsage/releases/download/v#{version}/AIUsage-#{version}-macOS.zip"
  name "AIUsage"
  desc "Track AI subscriptions, usage and coding agents from the menu bar"
  homepage "https://github.com/sylearn/AIUsage"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "AIUsage.app"

  uninstall quit: "com.aiusage.desktop"

  zap trash: [
    "~/.config/aiusage",
    "~/Library/Application Support/AIUsage",
    "~/Library/Caches/AIUsage",
    "~/Library/Caches/com.aiusage.desktop",
    "~/Library/HTTPStorages/com.aiusage.desktop",
    "~/Library/Preferences/com.aiusage.desktop.plist",
    "~/Library/WebKit/com.aiusage.desktop",
  ]

  caveats <<~EOS
    AIUsage isn't notarized by Apple, so macOS blocks it the first time.
    Open it once, then go to System Settings > Privacy & Security and
    click "Open Anyway".
  EOS
end
