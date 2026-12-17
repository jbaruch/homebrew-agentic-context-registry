class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.19.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.19.0/acr-darwin-arm64.tar.gz"
      sha256 "5c623dc11dbcb2b4d3d72107d018a9e78ca024343a82aee06b565c08108c14b7"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.19.0/acr-darwin-amd64.tar.gz"
      sha256 "7498b4ed21c5268c8a6ddcfc6515263c34f1e155ce02d3ecbe1bcd4d96e5b709"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.19.0/acr-linux-arm64.tar.gz"
      sha256 "21ce3c39917262fd692f60a228fd6c63d7af8e484a4ba3108ab6491f7be4bff0"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.19.0/acr-linux-amd64.tar.gz"
      sha256 "91f81d804e5d3b2e03c755a27ed93f324b18c6a1aef45ec4e7c17d824e736af0"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
