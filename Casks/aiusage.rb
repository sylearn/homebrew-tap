cask "aiusage" do
  version "0.21.5"
  sha256 "317d002b2a50fc8c3f566ebc6ce4db9c862fa266cee043675d2ef93e1c55e379"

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
