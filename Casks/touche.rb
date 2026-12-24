cask "touche" do
  version "0.1.0"
  sha256 "bdee8f0ec6fb0847dcaa2de0b85c47b4184a1adff8d26fbffbfba64f8c045e7e"

  url "https://github.com/lihaoyun6/Touche/releases/download/#{version}/Touche_v#{version}.dmg"
  name "Touche"
  desc "A better on-screen virtual keyboard for macOS."
  homepage "https://github.com/lihaoyun6/Touche"
  
  livecheck do
    url "https://github.com/lihaoyun6/Touche/releases/latest"
    strategy :page_match
    regex(%r{href=.*?/tag/v?(\d+(?:\.\d+)+)["' >]}i)
  end
  
  depends_on macos: ">= :monterey"

  app "Touche.app"

  zap trash: [
    "~/Library/HTTPStorages/com.lihaoyun6.Touche",
    "~/Library/Preferences/com.lihaoyun6.Touche.plist",
  ]
end
