class Yunta < Formula
  desc "Deterministic workflow engine for software teams working with coding agents"
  homepage "https://github.com/eulke/yunta"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/eulke/yunta/releases/download/v0.2.0/yunta-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "2983f13debc23594651d726cddfd5dafa27173480092daaf46255ba406a74137"
    end

    on_intel do
      url "https://github.com/eulke/yunta/releases/download/v0.2.0/yunta-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "ab19d9b278b430581bb641558930941655b920f2a6ac297b324dd1f95aedc881"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eulke/yunta/releases/download/v0.2.0/yunta-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8025c717a5f935e75a69b07a3e30653d3f7abbd200c7b0811bbd6733b922fbc8"
    end

    on_intel do
      url "https://github.com/eulke/yunta/releases/download/v0.2.0/yunta-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c8290f212121bcb80043a4149b3009c4c4384a48a20e7cff0f738652c6532f54"
    end
  end

  def install
    bin.install "yunta"
    generate_completions_from_executable(bin/"yunta", "completions")
  end

  test do
    assert_match "yunta #{version}", shell_output("#{bin}/yunta --version")
    assert_match "_yunta", shell_output("#{bin}/yunta completions bash")
  end
end
