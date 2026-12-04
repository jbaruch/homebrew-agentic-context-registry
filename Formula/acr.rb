class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.8.5"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.5/acr-darwin-arm64.tar.gz"
      sha256 "b4f47df515013ade9195683490b2848e7b03de88788b7a4e3082c9338a8395bc"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.5/acr-darwin-amd64.tar.gz"
      sha256 "1d989d2b96d4360cacdbed0dff44c5cc9b9f0ed48d38e2de979a0ae57df80d9e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.5/acr-linux-arm64.tar.gz"
      sha256 "ca61392dc77d47c181fdcf6f93c3c7bd4862d7b1040b036f7b8580a277d690e6"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.5/acr-linux-amd64.tar.gz"
      sha256 "96bc6fb9c94cd7698b9e50ba0877e2562d80a1d2a37b20542129a47cc4e73325"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
