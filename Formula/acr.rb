class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.17.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.17.0/acr-darwin-arm64.tar.gz"
      sha256 "b579b367f98501017a68f1428af3d968c542b30ab4413d71356f28dd6dd6224a"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.17.0/acr-darwin-amd64.tar.gz"
      sha256 "c62dc367de9db6f248adaea8ba8e24b3ab3cbb8df15c52acce693031cead2113"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.17.0/acr-linux-arm64.tar.gz"
      sha256 "acb00a49230b940100d4706db82ad6a3b17668acaee74c68e57430c058d6658e"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.17.0/acr-linux-amd64.tar.gz"
      sha256 "a296e25bc1170dd2f4093fc04765c8611bf2247009e6ae12d2dccd688913ad10"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
