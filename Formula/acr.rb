class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.7.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.7.0/acr-darwin-arm64.tar.gz"
      sha256 "f5d125362c5a9cdfc77fcd0c3872b79c300f40281fd3576700e02496e4a2810c"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.7.0/acr-darwin-amd64.tar.gz"
      sha256 "a52eca6a55d3ed517a034cb3fbffe96d60b13802a0da07befceb82dee42aad33"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.7.0/acr-linux-arm64.tar.gz"
      sha256 "f0ba6a21408c4d49fc35954a2d7e6b4257643f460f160cb943b1bc2670c0e5ee"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.7.0/acr-linux-amd64.tar.gz"
      sha256 "70021a477d906f2b6f3e1007e742b5bd14bcc345a3674dc60a345de9b6d26cf2"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
