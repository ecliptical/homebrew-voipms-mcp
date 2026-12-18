class VoipmsMcp < Formula
  desc "Local MCP server for VoIP.ms that keeps your API credentials on this machine"
  homepage "https://voipms-mcp.ecliptical.io"
  version "0.22.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.22.1/voipms-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "7d1d11b099b9036072a407540ff38859473b47a14018e569375cb0f400c663de"
    end
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.22.1/voipms-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "255df0d7de931cfab0f2eed2c6415ed8969eafc358213e9734591d89b103fa52"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.22.1/voipms-mcp-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5a33b5dbbf7a5dd86015a73a01856f4b777a7f49ae07b4d122307de770dfaf19"
    end
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.22.1/voipms-mcp-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a90ab2c2a42e6bfc45b3d56469b7a5dbe0377cb7f2ce614388aeec57cb400ba1"
    end
  end

  def install
    bin.install "voipms-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/voipms-mcp --version 2>&1")
  end
end
