class Kite < Formula
  desc "Command-line interface and terminal workspace for Zerodha Kite"
  homepage "https://github.com/zerodha/kite-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zerodha/kite-cli/releases/download/v0.3.2/kite-0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "68218ecf5bf31774bb868e5fc226e12cec7d6302f32e145f5c0187886af7a6de"
    end
    on_intel do
      url "https://github.com/zerodha/kite-cli/releases/download/v0.3.2/kite-0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "9f0d577f70b29d6a147242fbd4684ba2e00562c0457845f996b242bc9c4ffe4e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zerodha/kite-cli/releases/download/v0.3.2/kite-0.3.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "db161a0515e1ec9645a1ccf5523ff341a05000941ffef1464c4cc88bbb318aac"
    end
    on_intel do
      url "https://github.com/zerodha/kite-cli/releases/download/v0.3.2/kite-0.3.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0c1af8335bed52de329b9d0e14f61eac15d3b6d59296f745361eb6b7ab9c3774"
    end
  end

  def install
    bin.install "kite"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kite --version")
  end
end
