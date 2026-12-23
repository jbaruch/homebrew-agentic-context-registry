class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.22.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.22.0/acr-darwin-arm64.tar.gz"
      sha256 "54ad1ed026b097a4ae9c57cbb0eb4d80c9707263a512476c8b0865c9f15fe4da"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.22.0/acr-darwin-amd64.tar.gz"
      sha256 "dff0f0c0c5c0da69c4c461e019884fc0ff6f3ca20955632961fca7764fe11150"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.22.0/acr-linux-arm64.tar.gz"
      sha256 "ad767b4618cd997b5c6b0fbfad9bd337bf40dfd4bca66cdaf3b156e0cb6f00f5"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.22.0/acr-linux-amd64.tar.gz"
      sha256 "50850b99a529afabfed014d2a81fb4aed268f907b0f1b1f097f9b586e4c7ac48"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
