class Kndo < Formula
  desc "Deterministic code-graph, dead-code analyzer, and autofixer"
  homepage "https://github.com/eulke/kndo"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/eulke/kndo/releases/download/v0.1.0/kndo-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "969e78108097cfee4f628bbfccc17b844b5b283b8efa181d025f06c6bc403ba7"
    end

    on_intel do
      url "https://github.com/eulke/kndo/releases/download/v0.1.0/kndo-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "b92df46f87cc1051154989c29416f7ca46e8daf0392e60094d0bd86f715ab4dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eulke/kndo/releases/download/v0.1.0/kndo-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ef6759331b16e139059d4a5dc3c48c1980c8f7f9d796306eb27668b506eb709c"
    end

    on_intel do
      url "https://github.com/eulke/kndo/releases/download/v0.1.0/kndo-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "84ab0c41518f2a6c2610b71a17b4888c8847b57eabf185d53e737b51767c081d"
    end
  end

  def install
    bin.install "kndo"
    bin.install "kndo-mcp"
  end

  test do
    assert_match "kndo #{version}", shell_output("#{bin}/kndo --version")
    assert_match "nextjs", shell_output("#{bin}/kndo packs")
  end
end
