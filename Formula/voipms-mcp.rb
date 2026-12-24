class VoipmsMcp < Formula
  desc "Local MCP server for VoIP.ms that keeps your API credentials on this machine"
  homepage "https://voipms-mcp.ecliptical.io"
  version "0.22.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.22.2/voipms-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "b1057173c6c2b483015050d0dbb7cb789623bdfabb67d8a6d01c9c0ffa90b0e9"
    end
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.22.2/voipms-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "23faae6636f31fb958668d33ee378cc9620528822bbb220f2e9ba8e2802a0cd8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.22.2/voipms-mcp-x86_64-unknown-linux-musl.tar.gz"
      sha256 "be99abcd0a48eff8ce889daa7fd3e25aec9795b6ffaa7336288f29ce9d6eef54"
    end
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.22.2/voipms-mcp-aarch64-unknown-linux-musl.tar.gz"
      sha256 "238729e909d4aaee22171e9bca152768ad0f96f7bf0735e5004defe4a0f07fa1"
    end
  end

  def install
    bin.install "voipms-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/voipms-mcp --version 2>&1")
  end
end
