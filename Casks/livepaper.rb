cask "livepaper" do
  version "1.0.1"
  sha256 "e6a54ceda7a27cc852037e8537582ebaef190cd1bf17ade4dab1b8753b010cac"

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
