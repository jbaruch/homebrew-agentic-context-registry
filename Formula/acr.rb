class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.18.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.18.0/acr-darwin-arm64.tar.gz"
      sha256 "8810771c46996a766a2fbf85c5db53fd547177c540eeabbd17e9fe7d572efcb1"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.18.0/acr-darwin-amd64.tar.gz"
      sha256 "3d954fd23e38afa14b51ce31bf83e186fd8031f5d91a01fa098a49fe3447a084"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.18.0/acr-linux-arm64.tar.gz"
      sha256 "f4e3ee2459c1961b640ebf4df563bfc22ac82314c91713967eaa32ccf6788a3d"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.18.0/acr-linux-amd64.tar.gz"
      sha256 "3092e2308c421d4f603daa8e109ace88c6456fd337ea8db5eb4cdec0a28b56f3"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
