cask "turbo" do
  version "1.0.6"
  sha256 "faea205112b3aa80ece223ab17a18b0cc18c435691d301eecfd3e56f0dd9d472"

  url "https://github.com/IndieGoodies/Turbo/releases/download/#{version}/Turbo.dmg"
  name "Turbo"
  desc "Keyboard-first launcher with clipboard history, snippets, AI and extensions"
  homepage "https://indiegoodies.com/turbo"

  auto_updates true
  depends_on macos: :tahoe

  app "Turbo.app"

  zap trash: [
    "~/Library/Application Support/Turbo",
    "~/Library/Caches/com.onmyway133.Turbo",
    "~/Library/HTTPStorages/com.onmyway133.Turbo",
    "~/Library/Preferences/com.onmyway133.Turbo.plist",
    "~/Library/Saved Application State/com.onmyway133.Turbo.savedState",
  ]
end
