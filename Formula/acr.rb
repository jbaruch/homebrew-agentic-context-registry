class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.15.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.15.0/acr-darwin-arm64.tar.gz"
      sha256 "4461aa66eef5e304b7e4c901111349724a0c08125f25550780c2b96d625d1dcc"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.15.0/acr-darwin-amd64.tar.gz"
      sha256 "8cebe832cdc825692223e2c5b802c9b369779dbe769019528adcfd765ac40718"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.15.0/acr-linux-arm64.tar.gz"
      sha256 "a5cafd71fffa923f06867a207fb1b056084063962849caefb07140b91dc303c9"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.15.0/acr-linux-amd64.tar.gz"
      sha256 "d2365fa895b73c12a8da67e3be6b8b2da20e102de34f735d807fd7bd8ec406c3"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
