# frozen_string_literal: true

# Hex's dev channel: a signed, notarized build of anomalyco/hex for every push to dev.
# The app updates itself on that channel; update-hex-cask.yml moves this cask to the
# newest build once a day so fresh installs start current.
cask "hex" do
  # The download is addressed by its SHA-256, so the build's hash is part of the version.
  version "0.0.0-dev-1313,5977d6a1aa725d2650e98fedef080d27ea118b6d7e4f4e6313edc3c6372ab8fe"
  sha256 "5977d6a1aa725d2650e98fedef080d27ea118b6d7e4f4e6313edc3c6372ab8fe"

  url "https://anoma.ly/release/hex/files/#{version.csv.second}/Hex.dmg"
  name "Hex"
  desc "Local voice dictation"
  homepage "https://anoma.ly/hex/"

  livecheck do
    url "https://anoma.ly/release/hex/desktop/dev.json"
    strategy :json do |json|
      release = json["release"]
      "#{release["version"]},#{release.dig("targets", "macos-arm64-dmg", "sha256")}"
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Hex.app"
  binary "#{appdir}/Hex.app/Contents/MacOS/hex"

  uninstall quit: "anomaly.hex"

  zap trash: [
    "~/.config/hex",
    "~/Library/Application Support/hex",
    "~/Library/Caches/anomaly.hex",
    "~/Library/HTTPStorages/anomaly.hex",
    "~/Library/Preferences/anomaly.hex.plist",
    "~/Library/Saved Application State/anomaly.hex.savedState",
  ]
end
