class Yunta < Formula
  desc "Deterministic workflow engine for code agents"
  homepage "https://github.com/eulke/yunta"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/eulke/yunta/releases/download/v0.0.8/yunta-0.0.8-aarch64-apple-darwin.tar.gz"
      sha256 "b9d1fcb7ef4f5ad0cb8f09af52894739bda8d21ee32d523fc7ebe06f8068026e"
    end

    on_intel do
      url "https://github.com/eulke/yunta/releases/download/v0.0.8/yunta-0.0.8-x86_64-apple-darwin.tar.gz"
      sha256 "9f7147a5ba63235cb3e5c4d46ee59d329ca94eb4abf13ceb2f955857ab28bc98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eulke/yunta/releases/download/v0.0.8/yunta-0.0.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "20a59ba371d188304cd237092e65052f3c2393e163ecdcbb86cc226ce27eef6a"
    end

    on_intel do
      url "https://github.com/eulke/yunta/releases/download/v0.0.8/yunta-0.0.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8b5fcd10846d66d995ddbb5819d198d2b4b4c8ac2e734564346931a57bfef2d4"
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
