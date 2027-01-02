class Deckc < Formula
  desc "Pure-Rust Markdown & YAML to native editable PPTX compiler with live preview, linter & MCP server"
  homepage "https://github.com/longint2/deckc"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/longint2/deckc/releases/download/v0.6.1/deckc-macos-arm64"
      sha256 "a81cf5170b8cb6f8ad7c50d35fa3eb240bbccb9e3c1e81ce267548295fedbe1a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/longint2/deckc/releases/download/v0.6.1/deckc-linux-x86_64"
      sha256 "93e8a54426fcfc44933ae044a76cbb999c0c43b10d8016464746676594b5541f"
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
    assert_match "0.6.1", shell_output("#{bin}/deckc --version")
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
