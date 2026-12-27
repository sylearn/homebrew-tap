# sylearn/tap

Homebrew tap for [AIUsage](https://github.com/sylearn/AIUsage), which tracks AI subscriptions, usage and coding agents from the Mac menu bar.

```bash
brew install --cask sylearn/tap/aiusage
```

Requires macOS 14 or later.

**First launch:** AIUsage isn't notarized by Apple, so macOS blocks it once. Open it, then go to **System Settings → Privacy & Security** and click **Open Anyway**.

**Updates:** AIUsage updates itself. To update through Homebrew instead, run `brew upgrade --cask --greedy aiusage`.

**Uninstall:** `brew uninstall --cask aiusage`. Add `--zap` to delete its settings and usage history as well.

New releases are picked up here within about an hour.

---

[AIUsage](https://github.com/sylearn/AIUsage) 的 Homebrew 仓库。用上面的命令安装，需要 macOS 14 或以上版本。

**首次打开**：AIUsage 没有经过 Apple 公证，macOS 会拦一次。先打开它，再到「系统设置 → 隐私与安全性」点「仍要打开」。

**更新**：应用会自己更新。想通过 Homebrew 更新，运行 `brew upgrade --cask --greedy aiusage`。

**卸载**：`brew uninstall --cask aiusage`。加上 `--zap` 会连设置和用量记录一起删除。
