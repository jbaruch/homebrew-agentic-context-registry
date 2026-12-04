class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.8.7"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.7/acr-darwin-arm64.tar.gz"
      sha256 "e7139004643e63e398a8e20d85d51beca01f43d31ed6198239e814b3edb264bd"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.7/acr-darwin-amd64.tar.gz"
      sha256 "f9d81f34eedcdc33c35a0feaea3b1eede5fb3558554f55bb36b73725757d76d0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.7/acr-linux-arm64.tar.gz"
      sha256 "74fb9d390bd492182faf6608ba92ff27b41d7213c38f76921c75a919c4288889"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.7/acr-linux-amd64.tar.gz"
      sha256 "419d304f98fe4d1af11ff3a65f6144301e95f7cc43285d3f2b4509f2164649a0"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
