# frozen_string_literal: true

class Hypermakey < Formula
  desc "Minimal macOS Caps Lock to Hyper key daemon"
  homepage "https://github.com/stellarjmr/hypermakey"
  url "https://github.com/stellarjmr/hypermakey/releases/download/v0.2.2/hypermakey-v0.2.2-aarch64-apple-darwin.tar.gz"
  sha256 "07e658ad71cf39158592c34289460de2feb7e2b6bd2be68fff90317b3f5a36bd"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "hypermakey"
  end

  service do
    run [opt_bin/"hypermakey"]
    keep_alive true
    run_type :immediate
    # Input waits for hypermakey's event taps; don't let launchd throttle it.
    process_type :interactive
    log_path var/"log/hypermakey.log"
    error_log_path var/"log/hypermakey.log"
  end

  def caveats
    <<~EOS
      hypermakey requires macOS Accessibility permission before Caps Lock can be remapped:

        System Settings → Privacy & Security → Accessibility

      Grant permissions to:

        #{opt_bin}/hypermakey

      Then restart the service:

        brew services restart stellarjmr/tool/hypermakey

      If macOS denies the permission after an upgrade, switch hypermakey back on
      in the same list. Never remove hypermakey from the list or switch it off
      while the service is running; stop the service first.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hypermakey --version")
    # Release binaries are signed with the hardened runtime, which blocks DYLD_* code injection.
    assert_match(/flags=0x\h+\([^)]*runtime/, shell_output("codesign --display --verbose #{bin}/hypermakey 2>&1"))
  end
end
