class VoipmsMcp < Formula
  desc "Local MCP server for VoIP.ms that keeps your API credentials on this machine"
  homepage "https://voipms-mcp.ecliptical.io"
  version "0.21.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.0/voipms-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "6910ef98a0b282315e225c83b2bb78b244a68cb153d92baa41d68647bf34f482"
    end
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.0/voipms-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "d6f59179776b78db330b30de97b8693ef3395a7777652897f8a3bd9d9781f2e5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.0/voipms-mcp-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ee208ab8a36e7ab06339fc7f823abba38730ec853fc348ca685a24376cf06c65"
    end
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.0/voipms-mcp-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9b44ac1a5e5cc7af5e57e70f53694d0dae00ea4d141357b94472da1a2d5d15a4"
    end
  end

  def install
    bin.install "voipms-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/voipms-mcp --version 2>&1")
  end
end
