class Mcpctl < Formula
  desc "Declare MCP servers once for Claude Code and Zed, secrets in the OS store"
  homepage "https://github.com/mnemodoc/mcpctl"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mnemodoc/mcpctl/releases/download/v0.3.0/mcpctl-darwin-arm64"
      sha256 "c042a2ef6f859c01201ac5cfd38004e6feae86cad069d89bc169cc83fb8c4b09"
    end
    on_intel do
      url "https://github.com/mnemodoc/mcpctl/releases/download/v0.3.0/mcpctl-darwin-amd64"
      sha256 "46512503aeae92ba63f405f5162aab5a9c40997f8a920376f078c59c3c3f2f66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mnemodoc/mcpctl/releases/download/v0.3.0/mcpctl-linux-arm64"
      sha256 "ba90e89d19a4fad8cb5b613ac5e252352393dd0f12df0b03083a5b54b31f6f54"
    end
    on_intel do
      url "https://github.com/mnemodoc/mcpctl/releases/download/v0.3.0/mcpctl-linux-amd64"
      sha256 "02c508fea400eb32d4b8e6b8532cb3be4b57fd51fd6839ac10d71cf9e2377ff1"
    end
  end

  def install
    binary = Dir["mcpctl-*"].first
    bin.install binary => "mcpctl"
  end

  test do
    output = shell_output("#{bin}/mcpctl --version")
    assert_match version.to_s, output
  end
end
