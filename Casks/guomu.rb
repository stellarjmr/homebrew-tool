# frozen_string_literal: true

# Written by scripts/release-mac.sh in Guomu's repository: a change made here is overwritten.
cask "guomu" do
  version "0.5,9"
  sha256 "6af2ccd97791f787f198359d69c9dcea923f5f47b1b42d679402b98377da8d12"

  url "https://github.com/stellarjmr/homebrew-tool/releases/download/guomu-#{version.csv.first}-#{version.csv.second}/Guomu-#{version.csv.first}-#{version.csv.second}.tar.gz"
  name "Guomu"
  name "过目"
  desc "Look over what AI agents send to Guomu, on the Mac"
  homepage "https://github.com/stellarjmr/homebrew-tool"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Guomu.app"

  uninstall quit: "com.zhiminchen.GuomuMac"

  caveats <<~EOS
    Guomu is not notarized. On first launch, allow it in System Settings > Privacy & Security.
  EOS
end
