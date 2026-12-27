#!/bin/bash
# Install, check and remove the cask from this checkout. Meant for CI: it touches /Applications.
set -euo pipefail
[[ "${CI:-}" == "true" ]] || { echo "This installs AIUsage into /Applications; run it in CI." >&2; exit 1; }
cd "$(dirname "$0")/.."
export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_INSTALL_CLEANUP=1
version="$(sed -n 's/^  version "\(.*\)"$/\1/p' Casks/aiusage.rb)"

tap="$(brew --repository)/Library/Taps/sylearn/homebrew-tap"
rm -rf "$tap" && mkdir -p "$(dirname "$tap")" && cp -R . "$tap"
brew style --cask sylearn/tap/aiusage
brew install --cask sylearn/tap/aiusage
app="/Applications/AIUsage.app"
[[ "$(defaults read "$app/Contents/Info.plist" CFBundleShortVersionString)" == "$version" ]]
codesign --verify --deep --strict "$app"
brew uninstall --cask --zap sylearn/tap/aiusage
[[ ! -e "$app" ]]
echo "AIUsage $version installs and uninstalls cleanly."
