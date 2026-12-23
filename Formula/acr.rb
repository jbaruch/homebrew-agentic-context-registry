class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.21.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.21.0/acr-darwin-arm64.tar.gz"
      sha256 "19fccc1a82b5a35eef13f72d82a0f6b88051cdd7cc6f3193c92c024f252abff5"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.21.0/acr-darwin-amd64.tar.gz"
      sha256 "ac9cfdace3d789ebeb9530c673a7c37561c2df5ce47e2e80f50c4796db48e76e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.21.0/acr-linux-arm64.tar.gz"
      sha256 "adef996b300a009c2ad368c9ce826a399cd0a74cb8f716fd116964da5683986e"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.21.0/acr-linux-amd64.tar.gz"
      sha256 "51f2270dbf3a5d714422000647fa0b6c7d2f912d257b597f599d041a42ea25ca"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
