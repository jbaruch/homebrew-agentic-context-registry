class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.19.1"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.19.1/acr-darwin-arm64.tar.gz"
      sha256 "015c928bbf6231acb1a459087a5f8879237f861100aec3a440e1c355d4771625"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.19.1/acr-darwin-amd64.tar.gz"
      sha256 "e8e6b6514a0b5a84a0f167833af186894c92a4192912a1ee945c4e373893e847"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.19.1/acr-linux-arm64.tar.gz"
      sha256 "85f78ff0d07d64fd62607268f012482c5a5b9cddd438079e7182a10c4ffa835a"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.19.1/acr-linux-amd64.tar.gz"
      sha256 "d66f16689a419b4cb297ba1bad44e578f03ec048c53f974470ef29111d8c2e22"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
