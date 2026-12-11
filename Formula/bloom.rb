class Bloom < Formula
  desc "Config-driven terminal updater for developer tools"
  homepage "https://github.com/stellarjmr/bloom"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/stellarjmr/bloom/releases/download/v0.6.30/bm-darwin-arm64.tar.gz"
    sha256 "39dc5be2e045f3385a09539898f9daf51e3536853f29e7a4db78e38e59e3cba9"
  else
    url "https://github.com/stellarjmr/bloom/releases/download/v0.6.30/bm-darwin-amd64.tar.gz"
    sha256 "df19091b19e157632b1a916343d12727923830f88ab52bc540615715c1a80a05"
  end

  def install
    chmod 0755, "bm"
    chmod 0755, "bm-core"
    bin.install "bm"
    libexec.install "bm-core"
  end

  test do
    assert_match "bm v#{version}", shell_output("#{bin}/bm --version")
    (testpath/"config.toml").write <<~TOML
      [settings]
      progress_width = 8
      color = false

      [tasks]
      order = ["npm"]

      [tasks.npm]
      enabled = false
    TOML
    assert_match "no available tasks selected",
      shell_output("#{bin}/bm update --dry-run --only npm --config #{testpath}/config.toml")
  end
end
