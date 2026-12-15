class VoipmsMcp < Formula
  desc "Local MCP server for VoIP.ms that keeps your API credentials on this machine"
  homepage "https://voipms-mcp.ecliptical.io"
  version "0.21.7"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.7/voipms-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "e86fa2385baec070cd1ce138f8b7269fe78c88e3c118ea12f3b0c25b3d260658"
    end
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.7/voipms-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "2d86fe783c31de420631d57bcf052382bd1e8155b97fb39a4124f8d1125b9f88"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.7/voipms-mcp-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f87d94241c056106f05fffeb859ae582dfe0249016861a0ef02bc441b430c9d8"
    end
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.21.7/voipms-mcp-aarch64-unknown-linux-musl.tar.gz"
      sha256 "deed6d48ea05780269794d06a46e9ae73bc77e639db97ba99918ebe1ef993d9f"
    end
  end

  def install
    bin.install "voipms-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/voipms-mcp --version 2>&1")
  end
end
