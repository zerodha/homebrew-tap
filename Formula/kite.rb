class Kite < Formula
  desc "Command-line interface and terminal workspace for Zerodha Kite"
  homepage "https://github.com/zerodha/kite-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zerodha/kite-cli/releases/download/v0.3.5/kite-0.3.5-aarch64-apple-darwin.tar.gz"
      sha256 "264eab331f5a0a8e9b925c33e3f9bccb1d8f87f932928aab697ac036974cd043"
    end
    on_intel do
      url "https://github.com/zerodha/kite-cli/releases/download/v0.3.5/kite-0.3.5-x86_64-apple-darwin.tar.gz"
      sha256 "ba297aac0e87d952b45f6f7f07b246e14cece81f1602fe775ec4e1b46ee46fe6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zerodha/kite-cli/releases/download/v0.3.5/kite-0.3.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3d966113574b1489543662547e9fca928728ea1b1c2489d31606470f0a1c57d5"
    end
    on_intel do
      url "https://github.com/zerodha/kite-cli/releases/download/v0.3.5/kite-0.3.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8e4144ee753f186814fa662bad835ba45685b7562dd341cee6ce30014396346a"
    end
  end

  def install
    bin.install "kite"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kite --version")
  end
end
