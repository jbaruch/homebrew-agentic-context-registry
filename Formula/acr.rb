class Acr < Formula
  desc "GitHub-native package manager for coding-agent context"
  homepage "https://github.com/jbaruch/agentic-context-registry"
  version "0.20.1"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/jbaruch/agentic-context-registry/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.20.1/acr-darwin-arm64.tar.gz"
      sha256 "925f5363a36b904c4e5fd487b7400bba7e988cdc716a93dcfafc8b585c62568c"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.20.1/acr-darwin-amd64.tar.gz"
      sha256 "bcc743ebc8541ad1c5a899b457844682d461231e24a8ed0c4c59e6d41481292d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.20.1/acr-linux-arm64.tar.gz"
      sha256 "a5a78cbbe7db650c3b651140ee441bb789d77e4d6222628b50d740d4f6496681"
    else
      url "https://github.com/jbaruch/agentic-context-registry/releases/download/v0.20.1/acr-linux-amd64.tar.gz"
      sha256 "16edb35972e9b94604aa7d8ce8c7deae728c2640e487d77d6b14978ceda480f3"
    end
  end

  def install
    bin.install "acr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acr version")
  end
end
