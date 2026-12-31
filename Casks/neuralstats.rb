cask "neuralstats" do
  version "1.0.1"
  sha256 "162a607f29c39d6f9bd95ecf89508a062fdf9ace965efd333d8fec2bed6a68e7"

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
