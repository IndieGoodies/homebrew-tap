cask "turbo" do
  version "1.0.5"
  sha256 "8b94f5512a2d1559e2211cdab1fb111412886af468d7d8eebf942f98e9c7f07e"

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
