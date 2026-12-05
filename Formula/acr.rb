class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.11.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.11.0/acr-darwin-arm64.tar.gz"
      sha256 "bd641d76fbd8700062502e8b707950d0e7f37e566ced596d7dfec595532b216b"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.11.0/acr-darwin-amd64.tar.gz"
      sha256 "babbcf448d9bbdd31cee428ee5c731ea9623b72d6829a763d0035685ef231eb5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.11.0/acr-linux-arm64.tar.gz"
      sha256 "876eaa7c86134a3456a1407c308d1d23c075907abb68ad7e06c27d66dbfe3774"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.11.0/acr-linux-amd64.tar.gz"
      sha256 "ca2e9a553356c284fc40263358d833f0ce06f7799464998b2346224a6214e89b"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
