class VoipmsMcp < Formula
  desc "Local MCP server for VoIP.ms that keeps your API credentials on this machine"
  homepage "https://voipms-mcp.ecliptical.io"
  version "0.21.5"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.5/voipms-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "9da7ed13ddf0c32283d63d21425ad184bea10fe331a6c4b4d72c89f04c73c951"
    end
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.5/voipms-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "c95a08cf76c01a649c919e5278ff653bbedb9c10b43ce797afe769aca85b6677"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.5/voipms-mcp-x86_64-unknown-linux-musl.tar.gz"
      sha256 "71703553fd4a8f2c0ab2a2104553353e312608db95b1d366936b18ed1b0f5513"
    end
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.5/voipms-mcp-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7bebd88405a21f1fe8e85ddbcbdae6f90a03d77b6af677518e0b19def55131eb"
    end
  end

  def install
    bin.install "voipms-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/voipms-mcp --version 2>&1")
  end
end
