class Yunta < Formula
  desc "Deterministic workflow engine for software teams working with coding agents"
  homepage "https://github.com/eulke/yunta"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/eulke/yunta/releases/download/v0.4.0/yunta-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "4c41de3eec5652c5d52553bac5aee162838749262ee42ae6a712194c6779606c"
    end

    on_intel do
      url "https://github.com/eulke/yunta/releases/download/v0.4.0/yunta-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "f03d99daec6d1dbf780747ac129e602903eb2bd97a8b106756ae646b90aca64f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eulke/yunta/releases/download/v0.4.0/yunta-0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d65a09e48a0b2b4a00b123fe9308dc08bce456658db5ee40d69281239f63f459"
    end

    on_intel do
      url "https://github.com/eulke/yunta/releases/download/v0.4.0/yunta-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dc785124505823dd47d504d0130accde02e07820a0825a01d916bae1bfb92166"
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
