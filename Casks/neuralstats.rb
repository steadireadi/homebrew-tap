cask "neuralstats" do
  version "1.0.2"
  sha256 "3ff37a7355606b0495783bdd7f67bf66a42352395b8061b0e3bb903afab2dc58"

  url "https://neuralstats.app/downloads/NeuralStats.dmg"
  name "NeuralStats"
  desc "Menu bar system monitor for Apple Silicon"
  homepage "https://neuralstats.app"

  livecheck do
    url "https://neuralstats.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64

  app "NeuralStats.app"

  zap trash: [
    "~/Library/Application Support/NeuralStats",
    "~/Library/Caches/com.steadireadi.neuralstats",
    "~/Library/HTTPStorages/com.steadireadi.neuralstats",
    "~/Library/Preferences/com.steadireadi.neuralstats.plist",
  ]
end
