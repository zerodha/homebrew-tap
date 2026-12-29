class Kite < Formula
  desc "Command-line interface and terminal workspace for Zerodha Kite"
  homepage "https://github.com/zerodha/kite-cli"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zerodha/kite-cli/releases/download/v0.3.1/kite-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "5b64a199b584f96e7deeecd19c3802f5bc656f04fa9452802af6504234dc7905"
    end
    on_intel do
      url "https://github.com/zerodha/kite-cli/releases/download/v0.3.1/kite-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "6172b080c1e54c81a174947613fe8dbfc9512ad897f1583d5be4dbfe18354b10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zerodha/kite-cli/releases/download/v0.3.1/kite-0.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7891b8444b9a92a393c6239eb0e3bf5b8d09e61ee3f0932aaa8a898e3e275185"
    end
    on_intel do
      url "https://github.com/zerodha/kite-cli/releases/download/v0.3.1/kite-0.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f9a6768a4d709b63c203a0e0bde9aa2d1fdd54c77f15aa90c03afcb892d4e80c"
    end
  end

  def install
    bin.install "kite"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kite --version")
  end
end
