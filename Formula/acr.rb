class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.14.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.14.0/acr-darwin-arm64.tar.gz"
      sha256 "c563e38053d30a00869283cde6b939b7177ba3cb7bea89695c0e192c2e2ffa5e"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.14.0/acr-darwin-amd64.tar.gz"
      sha256 "9ed1685d78b4e9c2924195ef4f3e4f5b435afc50f24efb8ff455687a4cf5bd61"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.14.0/acr-linux-arm64.tar.gz"
      sha256 "0c303e47abd70328f6ccc9bf0dfbc41be82b88d3c565f1af33a816682d3212b1"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.14.0/acr-linux-amd64.tar.gz"
      sha256 "b105c43e4768df96d36583ca830cf5e7a9d364cb8d1557a424c7c4e09ecc1d03"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
