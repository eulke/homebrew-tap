class Yunta < Formula
  desc "Deterministic workflow engine for software teams working with coding agents"
  homepage "https://github.com/eulke/yunta"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/eulke/yunta/releases/download/v0.3.0/yunta-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "8a47d186c39aa60a0d063a306760e33d8f6cdaed5898f14cc6081ff4c1954d35"
    end

    on_intel do
      url "https://github.com/eulke/yunta/releases/download/v0.3.0/yunta-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "fb0abc686b1626fed43831e45d8dc83207303efd093aab3c114342da8f1748b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eulke/yunta/releases/download/v0.3.0/yunta-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d5dde7601f6813b6dde48ffadd5a8922e6e12fb86249ce6328da1e8e18f919cf"
    end

    on_intel do
      url "https://github.com/eulke/yunta/releases/download/v0.3.0/yunta-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "999aa772ab9db06c385494aeed564a64b29f06d2869acf122267c73492d57d91"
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
