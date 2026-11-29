class Termada < Formula
  desc "Run, review and control coding agents across machines"
  homepage "https://termada.dev"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/termada/termada/releases/download/v0.1.0/termada-aarch64-apple-darwin.tar.gz"
      sha256 "ed55e254039b899b4cc0631ecd66e41e319555082cb9ff16a38466bfa6c8c0d3"
    end
    on_intel do
      url "https://github.com/termada/termada/releases/download/v0.1.0/termada-x86_64-apple-darwin.tar.gz"
      sha256 "55d9d2fee426fa7e9ea7d3c75b6eff6497c21db433f80d72cfc4d43e50766a05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/termada/termada/releases/download/v0.1.0/termada-aarch64-unknown-linux-musl.tar.gz"
      sha256 "40fc8f157b705b5d5a574d37089a6798a38071e71c18f1d17514cb0d8809c1e5"
    end
    on_intel do
      url "https://github.com/termada/termada/releases/download/v0.1.0/termada-x86_64-unknown-linux-musl.tar.gz"
      sha256 "633afbe817aca0d839106baa5fddd3789003ff744c7009bbe0271eb34b33d6ca"
    end
  end

  def install
    bin.install "termada"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/termada --version")
  end
end
