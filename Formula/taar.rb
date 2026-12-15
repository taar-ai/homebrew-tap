class Taar < Formula
  desc "Taar command-line tools for voice agents"
  homepage "https://taar.ai"
  version "0.1.0-dev.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/taar-ai/taar-cli/releases/download/v0.1.0-dev.3/taar-dev-preview-darwin-arm64.tar.gz"
      sha256 "d5242756de20dcdf2a2e5496793bf46b009b471b6b08759d44f35577bc7e3091"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/taar-ai/taar-cli/releases/download/v0.1.0-dev.3/taar-dev-preview-linux-amd64.tar.gz"
      sha256 "398804f5ad4f16cd36c50848b3a7e95ad760f9825e3e8e8212122333db539392"
    end
  end

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"taar").write <<~SH
      #!/bin/sh
      export PATH="#{Formula["node"].opt_bin}:$PATH"
      exec "#{libexec}/taar" "$@"
    SH
  end

  test do
    assert_match "Taar CLI", shell_output("#{bin}/taar --help")
    assert_match "register", shell_output("#{bin}/taar agent --help")
  end
end
