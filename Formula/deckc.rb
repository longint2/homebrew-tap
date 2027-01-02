class Deckc < Formula
  desc "Pure-Rust Markdown & YAML to native editable PPTX compiler with live preview, linter & MCP server"
  homepage "https://github.com/longint2/deckc"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/longint2/deckc/releases/download/v0.6.0/deckc-macos-arm64"
      sha256 "af100c32c4698ad8a8d6968bd81c0b1386fadd6d11516cdc3def97cc762a8980"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/longint2/deckc/releases/download/v0.6.0/deckc-linux-x86_64"
      sha256 "17d27d748f6254b7215e15a0d2143ca68aa1364a46681f70effada524d61396d"
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "deckc-macos-arm64" => "deckc"
    elsif OS.linux? && Hardware::CPU.intel?
      bin.install "deckc-linux-x86_64" => "deckc"
    end
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/deckc --version")
    assert_match "deck:", shell_output("#{bin}/deckc schema")
    assert_match "earnings", shell_output("#{bin}/deckc templates")
    system bin/"deckc", "init", testpath/"demo.yaml", "--template", "arch"
    assert_path_exists testpath/"demo.yaml"
    system bin/"deckc", "check", testpath/"demo.yaml", "--json"
    (testpath/"slides.md").write("---\ntitle: Test\ntheme: swiss-light\n---\n# Hello\n- Item 1\n\n<!-- notes: Hello speaker -->\n")
    system bin/"deckc", "build", testpath/"slides.md", "-o", testpath/"slides.pptx"
    assert_path_exists testpath/"slides.pptx"
    assert_match "Hello speaker", shell_output("#{bin}/deckc to-md #{testpath}/slides.pptx")
  end
end
