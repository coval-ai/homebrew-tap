class Coval < Formula
  desc "CLI for Coval AI agent evaluation platform"
  homepage "https://coval.dev"
  version "0.11.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/coval-ai/cli/releases/download/v0.11.2/coval-macos-arm64.tar.gz"
      sha256 "0224820649848295bc4f1a24c761c83510156acb340a03788aca7f410f11f397"
    else
      url "https://github.com/coval-ai/cli/releases/download/v0.11.2/coval-macos-x64.tar.gz"
      sha256 "572f1fe9eb237e3bdc462f28fe6fa91a4d4ea497a4e38cec6ed05ec8844c4a4f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/coval-ai/cli/releases/download/v0.11.2/coval-linux-arm64.tar.gz"
      sha256 "39304a981b1a3e7fa06dfe1d3bddba55fef77c2dfab3ad09098abc2b747fc0b6"
    else
      url "https://github.com/coval-ai/cli/releases/download/v0.11.2/coval-linux-x64.tar.gz"
      sha256 "195814ba336b609b43e5e357e6fb8fb647a9a5681de04a224cf8b20879fe9023"
    end
  end

  def install
    bin.install "coval"
  end

  test do
    system "#{bin}/coval", "--version"
  end
end
