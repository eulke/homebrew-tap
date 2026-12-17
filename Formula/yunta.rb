class Yunta < Formula
  desc "Deterministic workflow engine for software teams working with coding agents"
  homepage "https://github.com/eulke/yunta"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/eulke/yunta/releases/download/v0.1.0/yunta-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "57b1bcb77f0f7b2e5979fee78557093f8855772aa7d5996a999c4d61d20d1a4c"
    end

    on_intel do
      url "https://github.com/eulke/yunta/releases/download/v0.1.0/yunta-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "62e8bba22f9a2f7e6718cd2f5be6d2b134e3a585d3d8a483e909f23b35263134"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eulke/yunta/releases/download/v0.1.0/yunta-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "74e0936783521d1d4017573c0be25d3c2192bdab6c0b0e250a040a237e99f7de"
    end

    on_intel do
      url "https://github.com/eulke/yunta/releases/download/v0.1.0/yunta-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eaeb8d88c9130af3118e060408216db032f704dd6e849b8df13a0be860e1c02e"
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
