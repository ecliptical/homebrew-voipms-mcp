class VoipmsMcp < Formula
  desc "Local MCP server for VoIP.ms that keeps your API credentials on this machine"
  homepage "https://voipms-mcp.ecliptical.io"
  version "0.21.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.1/voipms-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "d30f6536e7f21c94ee806b5f5974f271200d42b18bc0a0dfb004b5e60371b7ef"
    end
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.1/voipms-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "209843cf2ea6cc78c693a0e965edf37cb71aafefbaa17bf5f741cf566a46b01d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.1/voipms-mcp-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fc56b22fbd0fe9890f4fca682f5ffca09d196b517f3ae802e1087d4692388d18"
    end
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.1/voipms-mcp-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ab79c36b279f6c5fdac04ec58a0d1652f6ae9752f7f69ea8014763ab3d4d561e"
    end
  end

  def install
    bin.install "voipms-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/voipms-mcp --version 2>&1")
  end
end
