cask "aiusage" do
  version "0.21.4"
  sha256 "59fa04be0dae99d420c838c93df26b5f9d1be8aca543306a50f72a0a6e815efe"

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
