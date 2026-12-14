class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.16.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.16.0/acr-darwin-arm64.tar.gz"
      sha256 "516031ee0efafaccc83d32d3647bfed37facf5cb8642b159cfd01f937b1bb8ed"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.16.0/acr-darwin-amd64.tar.gz"
      sha256 "0d799c55cd46df7f3eec04591707059e0e1537e26195a614af2c7640f686aa3d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.16.0/acr-linux-arm64.tar.gz"
      sha256 "fd544ce3541677bd42533a88f02018aa75eb1678ea34ad956dfc4ea30645922a"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.16.0/acr-linux-amd64.tar.gz"
      sha256 "0700e5635eb2a3d2c9664b66324415ee30aed17abae832fea32597a7219a9579"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
