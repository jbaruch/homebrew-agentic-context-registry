class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.10.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.10.0/acr-darwin-arm64.tar.gz"
      sha256 "098a78b15110b92844ddc6749b8d354a313867f36bae5aebe4892e9cfac83cc0"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.10.0/acr-darwin-amd64.tar.gz"
      sha256 "20176f7bcf1ab6e1fad08f9e8f2c7efd99477cd9863d8a2c2b100eae1909f0de"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.10.0/acr-linux-arm64.tar.gz"
      sha256 "bb8a29a0ac6a844d6e30218ace9873d7e9b74b90683d7064d95817c683142556"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.10.0/acr-linux-amd64.tar.gz"
      sha256 "c6710d9f43e5ac596917b90de8233d5ea1f762ea342764196afc72616e9d5e9f"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
