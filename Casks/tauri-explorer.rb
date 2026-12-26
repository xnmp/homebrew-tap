cask "tauri-explorer" do
  version "0.55.0"
  sha256 "6864f9ae6297844134f050673a0cd98f3e78ff1a330d8052e8cd5d78cc2f865b"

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
