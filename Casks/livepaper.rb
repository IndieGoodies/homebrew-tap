cask "livepaper" do
  version "1.0.2"
  sha256 "9b959020ed699353b35c3bbb33dc5f753c9fa508c4a26a3f41d5d36275a9a3bb"

  url "https://github.com/onmyway133/livepaper/releases/download/#{version}/Livepaper.dmg"
  name "Livepaper"
  desc "Animated live wallpapers"
  homepage "https://indiegoodies.com/livepaper"

  auto_updates true
  depends_on macos: :tahoe

  app "Livepaper.app"

  zap trash: [
    "~/Library/Application Support/Livepaper",
    "~/Library/Caches/com.onmyway133.Livepaper",
    "~/Library/HTTPStorages/com.onmyway133.Livepaper",
    "~/Library/Preferences/com.onmyway133.Livepaper.plist",
    "~/Library/Saved Application State/com.onmyway133.Livepaper.savedState",
  ]
end
