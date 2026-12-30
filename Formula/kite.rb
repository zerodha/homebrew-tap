class Kite < Formula
  desc "Command-line interface and terminal workspace for Zerodha Kite"
  homepage "https://github.com/zerodha/kite-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zerodha/kite-cli/releases/download/v0.3.4/kite-0.3.4-aarch64-apple-darwin.tar.gz"
      sha256 "bea1ffd802d1d6ed3246550478a1f24738721c1c898fb1014accca28930d775e"
    end
    on_intel do
      url "https://github.com/zerodha/kite-cli/releases/download/v0.3.4/kite-0.3.4-x86_64-apple-darwin.tar.gz"
      sha256 "ed59d16c67560f24f65d6e1eb7ec6915c95c1b862055b2adb060a0acda670a1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zerodha/kite-cli/releases/download/v0.3.4/kite-0.3.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e0e8b0d1d9455b362367ef49f42441932a416f0477f305548a4e1f4055eac198"
    end
    on_intel do
      url "https://github.com/zerodha/kite-cli/releases/download/v0.3.4/kite-0.3.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f3dbc76c348b6af2d8a59fdd450e152881c86573b11aee2039242f7545d70aa0"
    end
  end

  def install
    bin.install "kite"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kite --version")
  end
end
