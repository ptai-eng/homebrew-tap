class Chronos < Formula
  desc "Single-binary Rust MCP server & CLI for 5D Code Graph, AST editing, and blast-radius gating"
  homepage "https://github.com/ptai-eng/chronos-agent"
  version "1.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ptai-eng/chronos-agent/releases/download/v#{version}/chronos-macos-arm64.tar.gz"
      sha256 "c7123737b55ef31ecb4d8a37fb09f0a5475740719a2b5869d5e544ec2c0bd5dd"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/ptai-eng/chronos-agent/releases/download/v#{version}/chronos-linux-x64.tar.gz"
      sha256 "2e426cffbec4279e7170cfa15153dd864d6ade93ceb034d1d7de8e93a48f36a9"
    end
  end

  def install
    bin.install "chronos"
    bin.install "chronos-mcp"
  end

  test do
    assert_match "CHRONOS", shell_output("#{bin}/chronos --help")
    assert_match "CHRONOS", shell_output("#{bin}/chronos-mcp --help")
  end
end
