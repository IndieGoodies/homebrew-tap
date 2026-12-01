cask "cleana" do
  version "1.5.0"
  sha256 "7d748306e380f33eeb46fc48d64a80ee140b14a1b27ef59616f8e1532a42bdff"

  url "https://github.com/onmyway133/Cleana/releases/download/#{version}/Cleana.dmg"
  name "Cleana"
  desc "Cleaner for developer caches, build output, simulators and app leftovers"
  homepage "https://indiegoodies.com/cleana"

  auto_updates true
  depends_on macos: :tahoe

  app "Cleana.app"

  zap trash: [
    "~/Library/Caches/com.indiegoodies.MacCleaner",
    "~/Library/HTTPStorages/com.indiegoodies.MacCleaner",
    "~/Library/Preferences/com.indiegoodies.MacCleaner.plist",
    "~/Library/Saved Application State/com.indiegoodies.MacCleaner.savedState",
  ]
end
