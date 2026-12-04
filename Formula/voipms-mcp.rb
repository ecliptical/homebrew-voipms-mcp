class VoipmsMcp < Formula
  desc "Local MCP server for VoIP.ms that keeps your API credentials on this machine"
  homepage "https://voipms-mcp.ecliptical.io"
  version "0.21.4"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.4/voipms-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "1bac79ae4ac2d1ddbf2d0f573e5c35ad4c02dc425b16f121fe1cc86e5c50d198"
    end
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.4/voipms-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "ab36fa3249f6655dc88a175794efcf86a2debb1fa302d16385bcf9cc9a7a689f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.4/voipms-mcp-x86_64-unknown-linux-musl.tar.gz"
      sha256 "314dbb0ed8b743d21ee0b2f0293fed98d966e29fbcfe89b1a12dbc66682c6e6b"
    end
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.4/voipms-mcp-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fa66c8d95b480548dea2932c85a627941497333df87fb06c19b82d053b5b5b1a"
    end
  end

  def install
    bin.install "voipms-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/voipms-mcp --version 2>&1")
  end
end
