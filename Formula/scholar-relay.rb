# frozen_string_literal: true

class ScholarRelay < Formula
  desc "Use Google Scholar in Safari with iCloud Private Relay left on"
  homepage "https://github.com/stellarjmr/scholar-relay"
  url "https://github.com/stellarjmr/scholar-relay/releases/download/v0.1.0/scholar-relay-v0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "d32cd41dd99fbc5bc0d7f8d367e224514d47140cd9607853b4e2b6cfa60597ed"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "scholar-relay"
  end

  # No `service do` block: `scholar-relay on` installs its own LaunchAgent and also sets
  # the system PAC file, which `brew services` cannot do.
  def caveats
    <<~EOS
      Turn it on. This starts the proxy now and at login, and points the system PAC
      file at it, so that only Google Scholar bypasses iCloud Private Relay:

        scholar-relay on

      Then quit Safari (Cmd+Q) and open it again.

      After `brew upgrade scholar-relay`, run `scholar-relay on` again to restart the proxy.
      Before `brew uninstall scholar-relay`, run `scholar-relay off` to restore your
      previous proxy settings.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scholar-relay --version")
    # Release binaries are signed with the hardened runtime, which blocks DYLD_* code injection.
    assert_match(/flags=0x\h+\([^)]*runtime/, shell_output("codesign --display --verbose #{bin}/scholar-relay 2>&1"))
  end
end
