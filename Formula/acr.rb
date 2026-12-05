class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.9.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.9.0/acr-darwin-arm64.tar.gz"
      sha256 "5f15040105c7d986032df447ec5803d466d1d8ef061660e1be58179d5534789b"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.9.0/acr-darwin-amd64.tar.gz"
      sha256 "6435627698e0b657ecb11a9c2301cdca25e90f29e2515a7ce408556a3d1f8c5e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.9.0/acr-linux-arm64.tar.gz"
      sha256 "6631af01b141a1a1beacc50afa877dea79dc0c46d221dd937a8d9aaedb3321e7"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.9.0/acr-linux-amd64.tar.gz"
      sha256 "015984d066aa055be3f4fbd53b9afbce9eead5a9d58ba38064c04eb35fa02f24"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
