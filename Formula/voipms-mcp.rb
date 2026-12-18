class VoipmsMcp < Formula
  desc "Local MCP server for VoIP.ms that keeps your API credentials on this machine"
  homepage "https://voipms-mcp.ecliptical.io"
  version "0.22.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.22.0/voipms-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "cb90d9a2ad89149cca1e0dd17335bdcd2dee67c987bd5d412b3d596ab9c15427"
    end
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.22.0/voipms-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "38ce9913814ac8c373b5ed9eb04f16768a42ff2c9cde8ad7ee406efdebce3c30"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.22.0/voipms-mcp-x86_64-unknown-linux-musl.tar.gz"
      sha256 "359643ee3f06f5e4d1fdaeef198dd0013b81633b24e8adc42a61c7cfe7cf0e85"
    end
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.22.0/voipms-mcp-aarch64-unknown-linux-musl.tar.gz"
      sha256 "db45dd59193f7e9ff3a5e16ccb40947a92d12c52c6fa26c702282904fd10f7ce"
    end
  end

  def install
    bin.install "voipms-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/voipms-mcp --version 2>&1")
  end
end
