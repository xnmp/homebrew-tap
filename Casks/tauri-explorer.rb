cask "tauri-explorer" do
  version "0.54.1"
  sha256 "7ec8764073ef20a8319e1f15e1fe5fb4cd0cd2a67fb9f721d24ac2a729a53cfe"

  url "https://github.com/xnmp/tauri-explorer/releases/download/v#{version}/tauri-explorer_#{version}_aarch64.dmg"
  name "Tauri Explorer"
  desc "Keyboard-first file manager with fuzzy quick-open and a command palette"
  homepage "https://github.com/xnmp/tauri-explorer"

  # The app updates itself; brew upgrade leaves it to the in-app updater.
  auto_updates true
  depends_on arch: :arm64

  app "tauri-explorer.app"

  zap trash: [
    "~/Library/Application Support/io.github.xnmp.tauri-explorer",
    "~/Library/Application Support/tauri-explorer",
    "~/Library/Caches/io.github.xnmp.tauri-explorer",
    "~/Library/Logs/io.github.xnmp.tauri-explorer",
    "~/Library/Preferences/io.github.xnmp.tauri-explorer.plist",
    "~/Library/Saved Application State/io.github.xnmp.tauri-explorer.savedState",
    "~/Library/WebKit/io.github.xnmp.tauri-explorer",
  ]
end
