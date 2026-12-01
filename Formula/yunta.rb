class Yunta < Formula
  desc "Deterministic workflow engine for code agents"
  homepage "https://github.com/eulke/yunta"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/eulke/yunta/releases/download/v0.0.7/yunta-0.0.7-aarch64-apple-darwin.tar.gz"
      sha256 "4ffd710ebe06b55043998ca5ca38c22183ab7164f3a1a2bff1ff60d9f873b691"
    end

    on_intel do
      url "https://github.com/eulke/yunta/releases/download/v0.0.7/yunta-0.0.7-x86_64-apple-darwin.tar.gz"
      sha256 "4330d71bdcb45c37a9642a20e607d314343a6535f5c4c992a2adb5baf08c8a0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eulke/yunta/releases/download/v0.0.7/yunta-0.0.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7b7cb797665822658fb08d4c2bf9062cd3c96d4146d791c7b7ac6d5f54685659"
    end

    on_intel do
      url "https://github.com/eulke/yunta/releases/download/v0.0.7/yunta-0.0.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8d755eed91593d16e9f8bc325c402405e19483f461b387aba803d17cbf84b04c"
    end
  end

  def install
    bin.install "yunta"
    generate_completions_from_executable(bin/"yunta", "completions")
  end

  test do
    assert_match "yunta #{version}", shell_output("#{bin}/yunta --version")
    assert_match "tasks", shell_output("#{bin}/yunta schema")
  end
end
