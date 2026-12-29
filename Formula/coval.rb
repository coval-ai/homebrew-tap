class Coval < Formula
  desc "CLI for Coval AI agent evaluation platform"
  homepage "https://coval.dev"
  version "0.11.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/coval-ai/cli/releases/download/v0.11.5/coval-macos-arm64.tar.gz"
      sha256 "ddfe55a5da7da5608912a3b3c831b4c29a2b4e5a84aee82181d8a608c03be3c9"
    else
      url "https://github.com/coval-ai/cli/releases/download/v0.11.5/coval-macos-x64.tar.gz"
      sha256 "2e940274fcef171eb2bd43165f6d56a068a9af59d9b1cd281b9cd9709939ee93"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/coval-ai/cli/releases/download/v0.11.5/coval-linux-arm64.tar.gz"
      sha256 "8cc85e37c64069b155ccd4e4f9f60200d848fe262ef130947f9d8e58cd99b113"
    else
      url "https://github.com/coval-ai/cli/releases/download/v0.11.5/coval-linux-x64.tar.gz"
      sha256 "c0196fd50328104228db089394bca5fc5bbc509738f7dee5e414c1d5cdf8b44e"
    end
  end

  def install
    bin.install "coval"
  end

  test do
    system "#{bin}/coval", "--version"
  end
end
