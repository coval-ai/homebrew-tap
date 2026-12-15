class Coval < Formula
  desc "CLI for Coval AI agent evaluation platform"
  homepage "https://coval.dev"
  version "0.11.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/coval-ai/cli/releases/download/v0.11.3/coval-macos-arm64.tar.gz"
      sha256 "72bbadbf04da1e87e9fb443f6d6c3f65f67167c7657fc6320f3d6e76290f8e71"
    else
      url "https://github.com/coval-ai/cli/releases/download/v0.11.3/coval-macos-x64.tar.gz"
      sha256 "964bf2ab6bca09663d185aa9b0fa6c57b231085584779ccf9e70896e37ad5cad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/coval-ai/cli/releases/download/v0.11.3/coval-linux-arm64.tar.gz"
      sha256 "c9e80443251807f77a541add6e093dbe6bd1dc8f29142c7b9f0f4f5076f181b4"
    else
      url "https://github.com/coval-ai/cli/releases/download/v0.11.3/coval-linux-x64.tar.gz"
      sha256 "ed8cda4444ea9b886cdb424ecc439ed3911387b2a4637c28cf2453e27c301623"
    end
  end

  def install
    bin.install "coval"
  end

  test do
    system "#{bin}/coval", "--version"
  end
end
