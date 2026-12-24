cask "touche" do
  version "0.1.0"
  sha256 "3cddb9e06af9bea987a5e44c21c7eb91592914f7890e22d3a02c7449a3e51dad"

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
