class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.23.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.23.0/acr-darwin-arm64.tar.gz"
      sha256 "c79f5e23da327444b21711d44a99c2844abbcf091a95cf17ab4eaf30a2a92fb1"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.23.0/acr-darwin-amd64.tar.gz"
      sha256 "59dc88d4c9547abb942fc8b61037c8035410b1671411274e6d17d7f0c6c2c17d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.23.0/acr-linux-arm64.tar.gz"
      sha256 "24a5e3af713795032d9ca917be1759fdd2fb614aa7880000433c96ffc8d4e372"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.23.0/acr-linux-amd64.tar.gz"
      sha256 "6db2d0b7466e547fe57d6103f2ce0c96f0776cc2a0c7ff22c981867133200556"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
