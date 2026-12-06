class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.12.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.12.0/acr-darwin-arm64.tar.gz"
      sha256 "41abbabe39a2ba0a80dcba638ff8c48330b2a59d9f4eef161eddb20a5c554316"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.12.0/acr-darwin-amd64.tar.gz"
      sha256 "b98fefb686c10a14423d311b47e039b01c063c526ed61911aed9f2875d4be2dc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.12.0/acr-linux-arm64.tar.gz"
      sha256 "b1028aeebc14a46d8fffba41bccf633b8d1503fe3ab1e09d7348d5bdc84a58a3"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.12.0/acr-linux-amd64.tar.gz"
      sha256 "be1d8d70285591f378a014df7cfc71028e3cb15a655a40de0c33709152c32163"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
