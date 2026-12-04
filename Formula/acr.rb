class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.8.6"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.6/acr-darwin-arm64.tar.gz"
      sha256 "9a54bdb7401453afffb0c1d6fafcafccddde7b0a661475ff294746b0e0084973"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.6/acr-darwin-amd64.tar.gz"
      sha256 "34eb9022efe35e54bbea208901d6c31020a00c8b437eba2cceeda6770d97f583"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.6/acr-linux-arm64.tar.gz"
      sha256 "83d899abc726232659be924995163f2882094b4a05aabd6a6516b8f5a9dd76cb"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.6/acr-linux-amd64.tar.gz"
      sha256 "7e17682f8ad2100a704cd2e9e3a6c6cf1184c1ac4f7ebce9ca6164db7fe95b8e"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
