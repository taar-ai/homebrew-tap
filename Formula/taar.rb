class Taar < Formula
  desc "Taar command-line tools for voice agents"
  homepage "https://taar.ai"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/taar-ai/taar-cli/releases/download/v0.1.0/taar-darwin-arm64.tar.gz"
      sha256 "6ee1ba8e16883c1ac3f535187238d9b37470f264d7d35b2e364f67574e1945d0"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/taar-ai/taar-cli/releases/download/v0.1.0/taar-linux-amd64.tar.gz"
      sha256 "3f0a8a779a9f61396667064b4fa153a1254b3e976e4388a4618edafd71cf8176"
    end
    on_arm do
      url "https://github.com/taar-ai/taar-cli/releases/download/v0.1.0/taar-linux-arm64.tar.gz"
      sha256 "4067249f917731487ee3f9f99fcc60eea00ceb23eab88f314604336ab635ab33"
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
    assert_equal "0.1.0", shell_output("#{bin}/taar --version").strip
    assert_match "register", shell_output("#{bin}/taar agent --help")
  end
end
