class Coval < Formula
  desc "CLI for Coval AI agent evaluation platform"
  homepage "https://coval.dev"
  version "0.11.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/coval-ai/cli/releases/download/v0.11.4/coval-macos-arm64.tar.gz"
      sha256 "da6fa57bf6868f95c7a0cbd3aca7a85d74c3414f3518aecd06e7db60b26b42d3"
    else
      url "https://github.com/coval-ai/cli/releases/download/v0.11.4/coval-macos-x64.tar.gz"
      sha256 "94b772c853806c1852e6d016d4c909f89bf979e0833b408ae8afbcb720b6fb01"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/coval-ai/cli/releases/download/v0.11.4/coval-linux-arm64.tar.gz"
      sha256 "5541f6fac47521f99e0e9c6bb74c9befd780fcc23f8a94563205597ac67b3457"
    else
      url "https://github.com/coval-ai/cli/releases/download/v0.11.4/coval-linux-x64.tar.gz"
      sha256 "cd431878b13a8ac75481ea99a8e8fd3cd989c77069ff592c1ec3d81d950a9cd7"
    end
  end

  def install
    bin.install "coval"
  end

  test do
    system "#{bin}/coval", "--version"
  end
end
