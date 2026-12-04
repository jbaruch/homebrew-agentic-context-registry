class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.8.3"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.3/acr-darwin-arm64.tar.gz"
      sha256 "5b806024b4ba6d8b59c062d4bf27a25704b577ad281e3aebebec07c7fb8464c1"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.3/acr-darwin-amd64.tar.gz"
      sha256 "257641cf814d945af56503024bf07ce5949fa30791ec4881bca4d45ebb1ddc9b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.3/acr-linux-arm64.tar.gz"
      sha256 "0506ca349c89252989c135c3875954f06ae8d13b99059f3e9634fc0a53347103"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.3/acr-linux-amd64.tar.gz"
      sha256 "15340953223467337a90a5952cbaf8e4055a597ee28de4fdea254a8882d7acb7"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
