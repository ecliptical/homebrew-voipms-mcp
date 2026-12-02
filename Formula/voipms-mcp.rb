class VoipmsMcp < Formula
  desc "Local MCP server for VoIP.ms that keeps your API credentials on this machine"
  homepage "https://voipms-mcp.ecliptical.io"
  version "0.21.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.3/voipms-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "31be06d43de3faeb326ee9361a94533c098ea4d2613f44fe3f0b334bf84e1eb8"
    end
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.3/voipms-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "28c88ac7229d40fba1c5f26b9d557088071a728bed1642916f0c169a09137532"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.3/voipms-mcp-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eb7dc1b5fbe3947ffcae7a96dd29138ad69b0853f407ce725fbfc338d37af135"
    end
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.3/voipms-mcp-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5f30bb7c21db75c279d00a75272147d92f9bd05b0fcd535917f0e04da104ca28"
    end
  end

  def install
    bin.install "voipms-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/voipms-mcp --version 2>&1")
  end
end
