class Yunta < Formula
  desc "Deterministic workflow engine for code agents"
  homepage "https://github.com/eulke/yunta"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/eulke/yunta/releases/download/v0.0.6/yunta-0.0.6-aarch64-apple-darwin.tar.gz"
      sha256 "283c2e71bfdf279e51a78fd3cff8ed6c84ab73c88f40adac29ded243ea05e5a9"
    end

    on_intel do
      url "https://github.com/eulke/yunta/releases/download/v0.0.6/yunta-0.0.6-x86_64-apple-darwin.tar.gz"
      sha256 "5f521e4d97a42ed7bc2544c8d73359e6711583f2da76beb3a7bdb0ba73e06ff8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eulke/yunta/releases/download/v0.0.6/yunta-0.0.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aead35ed02c71d10e89b436547ccc4900dbd2a0559643219b3906a4f110f9746"
    end

    on_intel do
      url "https://github.com/eulke/yunta/releases/download/v0.0.6/yunta-0.0.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d605cc3a246567717d12bdc42b57afa0b2dea5239e7c63294e8833d68efba84c"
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
