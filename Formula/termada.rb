class Termada < Formula
  desc "Run, review and control coding agents across machines"
  homepage "https://termada.dev"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/termada/termada/releases/download/v0.2.0/termada-aarch64-apple-darwin.tar.gz"
      sha256 "6dcb1351722c364e67d8e7fcb3d68994a6f429576b7b9ccef3f40ecbb37f52ee"
    end
    on_intel do
      url "https://github.com/termada/termada/releases/download/v0.2.0/termada-x86_64-apple-darwin.tar.gz"
      sha256 "80e8d84f069e79db266a77fecd63d95dbd9e6bd3a42e9dd52e5cefde1ebaa9a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/termada/termada/releases/download/v0.2.0/termada-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9757aaf3a9118e2d0d0b7e6fa6ffad142c6dd92dde549a09b1fb84e40d22cf3f"
    end
    on_intel do
      url "https://github.com/termada/termada/releases/download/v0.2.0/termada-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d413b1bdc4b64259144eabffe460b12939a4f0aaae87e9cdf3fc7b87255c640b"
    end
  end

  def install
    bin.install "termada"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/termada --version")
  end
end
