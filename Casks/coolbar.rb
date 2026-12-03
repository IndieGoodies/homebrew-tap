cask "coolbar" do
  version "1.6.1"
  sha256 "11590677f3d9486e9130cc42820f819b1f950de0cf8048c371a93e93087688a0"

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
