class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.8.2"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.2/acr-darwin-arm64.tar.gz"
      sha256 "5c6915eb5b8ca5239afb0ba79bba35f78d9ee99751e5ba63890a2a1444dd50b5"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.2/acr-darwin-amd64.tar.gz"
      sha256 "0cb102c812d9db4718c1510a3f2c6c04c4b592c76e9aa0548f6958d96021dd03"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.2/acr-linux-arm64.tar.gz"
      sha256 "ffdd312347a5177f9fbe851270dd4577e7c2ec4740dfcb4384c30f3948e12800"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.8.2/acr-linux-amd64.tar.gz"
      sha256 "66fdc81c1bde31ed3d5b3741b879791cfd24e8cf4ea0d34a80ae87998bc8fbdf"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
