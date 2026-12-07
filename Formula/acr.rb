class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.13.1"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.13.1/acr-darwin-arm64.tar.gz"
      sha256 "110127531f0cc73550d1cde2873342c06620bbbb26b6353d22030700d34817c2"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.13.1/acr-darwin-amd64.tar.gz"
      sha256 "5bcbd0266d86cd2a70f13a6faac697147c56d2d91903a37c6071fd7a64140d40"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.13.1/acr-linux-arm64.tar.gz"
      sha256 "af3d29b1845bca81750e965db0f6b7d6cf8991a4134fd3e5ba62f2db00e8bd27"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.13.1/acr-linux-amd64.tar.gz"
      sha256 "df1e845583da57ac23153a78f4ad270549c106b98d516f92974e52aff584893d"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
