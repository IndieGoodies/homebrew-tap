cask "coolbar" do
  version "1.6.0"
  sha256 "c929c1fb1688af56460641a6bba122388dc2d3b3827de989a09cc8f89bde605b"

  url "https://github.com/IndieGoodies/Coolbar/releases/download/#{version}/Coolbar.dmg"
  name "Coolbar"
  desc "Menu bar bookmarks for files, links, text and images"
  homepage "https://indiegoodies.com/coolbar"

  auto_updates true
  depends_on macos: :sequoia

  app "Coolbar.app"

  zap trash: [
    "~/Library/Application Support/com.indiegoodies.LaunchDay",
    "~/Library/Caches/com.indiegoodies.LaunchDay",
    "~/Library/Group Containers/555LCL8R2S.com.indiegoodies.LaunchDay",
    "~/Library/HTTPStorages/com.indiegoodies.LaunchDay",
    "~/Library/Preferences/com.indiegoodies.LaunchDay.plist",
    "~/Library/Saved Application State/com.indiegoodies.LaunchDay.savedState",
  ]
end
