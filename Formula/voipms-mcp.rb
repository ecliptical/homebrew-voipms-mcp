class VoipmsMcp < Formula
  desc "Local MCP server for VoIP.ms that keeps your API credentials on this machine"
  homepage "https://voipms-mcp.ecliptical.io"
  version "0.21.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.2/voipms-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "d22c95758ca1428d7fd34f598730143a9439391b950de4a824e7cd958a18cf60"
    end
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.2/voipms-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "133fff5e5f06108d285028509ab3268772d40574431309c90c0ced6d7a1045dd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.2/voipms-mcp-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f27c7f750ddb3bebfc6f7e1119e1dae200f6786925e0fbfd8930c9a00415cd98"
    end
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.2/voipms-mcp-aarch64-unknown-linux-musl.tar.gz"
      sha256 "22e42574dc3acc1ef6451522a5d715c40fdb82dd97510e72e6f4d3d114a516a3"
    end
  end

  def install
    bin.install "voipms-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/voipms-mcp --version 2>&1")
  end
end
