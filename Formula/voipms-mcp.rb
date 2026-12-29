class VoipmsMcp < Formula
  desc "Local MCP server for VoIP.ms that keeps your API credentials on this machine"
  homepage "https://voipms-mcp.ecliptical.io"
  version "0.22.4"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.22.4/voipms-mcp-aarch64-apple-darwin.tar.gz"
      sha256 "e1989d27b4018f7971ff8f65eef253fa99258dff728ab22a8fd3acef1729ea91"
    end
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.22.4/voipms-mcp-x86_64-apple-darwin.tar.gz"
      sha256 "44c493c2ba07cf24e992a763dfb7794caab25fbd1e34ec2f80bb005e6585f653"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.22.4/voipms-mcp-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f21d93243428586f3a87e7f6496038a46f70505b3ffe42a0d946440010576db6"
    end
    on_arm do
      url "https://github.com/ecliptical/homebrew-voipms-mcp/releases/download/v0.22.4/voipms-mcp-aarch64-unknown-linux-musl.tar.gz"
      sha256 "54e903a45f94c9ae4153a04e4a58cb6cf611f95149e8fca4ce3f493ec73d0344"
    end
  end

  def install
    bin.install "voipms-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/voipms-mcp --version 2>&1")
  end
end
