class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.20.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.20.0/acr-darwin-arm64.tar.gz"
      sha256 "99076d7a40b8bb86c63434830df7cb5de7c2064d0a9c315cddd753b960005600"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.20.0/acr-darwin-amd64.tar.gz"
      sha256 "383ca1a87ed82083bdf703d979aa7781e4ef30b523ae4aa04fc1cd97a3a94f3d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.20.0/acr-linux-arm64.tar.gz"
      sha256 "483d829319ae9d254b4e0b4b2cdc64ff2bb11682e3c70b68a0ed71bdfaf51421"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.20.0/acr-linux-amd64.tar.gz"
      sha256 "7076eaec0cc2c9c8a8e65dbfc22a5793df62bf548f20209d37db2d94ae94d053"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
