# frozen_string_literal: true

# Written by scripts/release-mac.sh in Guomu's repository: a change made here is overwritten.
cask "guomu" do
  version "0.4,7"
  sha256 "2eba56dc399b9dc1b3de323f2e6569354da9dfcf9fe15d063dfc988ae8c1cd52"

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
    没有公证：第一次打开时系统会拦一次。点“完成”（不要点“移到废纸篓”），
    再到“系统设置 → 隐私与安全性”点“仍要打开”。以后升级，签名不变，不会再拦。
    放行以前，终端和 agent 里的 gm 也会停在这个提示上：装完先打开一次过目。
    升级以后，正在运行的 gm mcp 接着用旧版，重启 agent 才是新的。
  EOS
end
