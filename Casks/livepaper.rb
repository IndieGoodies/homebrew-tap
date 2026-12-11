cask "livepaper" do
  version "1.0.0"
  sha256 "45a7a009d0af910e469d682feea10df40915e9f5b9d8edf63e435220f17a7a17"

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
