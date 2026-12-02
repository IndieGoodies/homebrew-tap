cask "savemode" do
  version "1.0.5"
  sha256 "1e7efe1433b455b680af44641b1947171c2bff890f91fcfd14dca049be42f771"

  url "https://github.com/IndieGoodies/SaveMode/releases/download/#{version}/SaveMode.dmg"
  name "SaveMode"
  desc "Menu bar data usage monitor that blocks chosen apps on hotspots"
  homepage "https://indiegoodies.com/savemode"

  auto_updates true
  depends_on macos: :sonoma

  app "SaveMode.app"

  zap trash: [
    "~/Library/Containers/com.indiegoodies.SaveMode",
    "~/Library/Group Containers/group.com.indiegoodies.SaveMode",
  ]
end
