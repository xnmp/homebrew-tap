cask "tauri-explorer" do
  version "0.52.1"
  sha256 "f8a9897bc8a8b42b55ab574484f18c3d303f02521afc6c6c15789c43e34bd544"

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
