cask "tauri-explorer" do
  version "0.52.0"
  sha256 "1d92f212fbdfdf9f446962708192e980cb86457818c7357ce22cd5a1e1dc7ac0"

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
