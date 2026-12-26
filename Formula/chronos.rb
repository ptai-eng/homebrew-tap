class Chronos < Formula
  desc "Single-binary Rust MCP server & CLI for 5D Code Graph, AST editing, and blast-radius gating"
  homepage "https://github.com/ptai-eng/chronos-agent"
  version "1.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ptai-eng/chronos-agent/releases/download/v#{version}/chronos-macos-arm64.tar.gz"
      sha256 "48d0a2fc9720de8c2a44f6f6e1732894f5a12a76fce57cd4bd9a5ed6bc139d15"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/ptai-eng/chronos-agent/releases/download/v#{version}/chronos-linux-x64.tar.gz"
      sha256 "f95b8f32fef4c53e9afb235ab6898cc01bd6759d10388d13a8ac6550a1984d06"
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
