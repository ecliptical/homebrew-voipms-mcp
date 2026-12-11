class VoipmsMcp < Formula
  desc "Local MCP server for VoIP.ms that keeps your API credentials on this machine"
  homepage "https://voipms-mcp.ecliptical.io"
  version "0.21.6"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.6/voipms-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "2630d85b3e90fee6106c1979512fc59a5680bf79afe02ab074dfe67f61a076e1"
    end
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.6/voipms-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "0d66999b179c8ae1226dede594710be7cf9ff68930c5bda77b1906e929d529cd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.6/voipms-mcp-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a8e4bcd654a62403fb896a5bbb6aa572df2bc94683feddf08604d1e67a6c14c9"
    end
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.6/voipms-mcp-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f81d251cdffcfdac9e8795a90bd6b685c01d1b9704ba46235b9039f30753301e"
    end
  end

  def install
    bin.install "voipms-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/voipms-mcp --version 2>&1")
  end
end
