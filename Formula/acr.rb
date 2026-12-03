class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.8.1"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.1/acr-darwin-arm64.tar.gz"
      sha256 "fa8642f7f4f8d43f2671d48e95af261313bec9672c74111d6c74fbc755617bd8"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.1/acr-darwin-amd64.tar.gz"
      sha256 "8fbbc96a758aad3b176971e5af774e7b08e462ee9a95f54c3206f9047b338ec4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.1/acr-linux-arm64.tar.gz"
      sha256 "1b2d868e3ed1a509d6a3273a8fc8616edbcc7fd5d3c0545f5ec4344d2822b69b"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.1/acr-linux-amd64.tar.gz"
      sha256 "9be04e37b073445d81903251d1df42fd7173c97460b454f1ef7c2a5af1bfc57d"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
