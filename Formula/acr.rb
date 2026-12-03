class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.8.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.0/acr-darwin-arm64.tar.gz"
      sha256 "be166895d5d138ee5b3e256c01fcdf6f1259f919cab7d645c5fa6131146ad6d9"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.0/acr-darwin-amd64.tar.gz"
      sha256 "562bb342da31fe5f46ea308a5b218172f900c9ba3aa73d2f515d7a2a6474c8a4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.0/acr-linux-arm64.tar.gz"
      sha256 "d0e64e3ecb2bede7372f23be29d993992be4ac59b5a86fa4ef93153b2521aa75"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.0/acr-linux-amd64.tar.gz"
      sha256 "8b806677bdec211d8795dbf757c804ba0c718086f3e7cca20c920cd9fa0824b0"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
