# frozen_string_literal: true

# Written by scripts/release-mac.sh in Guomu's repository: a change made here is overwritten.
cask "guomu" do
  version "0.5,15"
  sha256 "14759349ed5554207fa9be2b97f4b5821baf7a3e075fa0a7432afe5fa471ab75"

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
