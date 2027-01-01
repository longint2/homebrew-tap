class Deckc < Formula
  desc "Pure-Rust Markdown & YAML to native editable PPTX compiler with linter & MCP server"
  homepage "https://github.com/longint2/deckc"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/longint2/deckc/releases/download/v0.5.0/deckc-macos-arm64"
      sha256 "9d6b3ae65675b58feef2e8b1dd2ba3ea2d944517e5ac66b157f5da12b14fdbac"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/longint2/deckc/releases/download/v0.5.0/deckc-linux-x86_64"
      sha256 "907b7e820e4a334104bee97d1e22fc292a284b765004adf89cb32ac55f3500cd"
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
    assert_match "0.5.0", shell_output("#{bin}/deckc --version")
    assert_match "deck:", shell_output("#{bin}/deckc schema")
    assert_match "earnings", shell_output("#{bin}/deckc templates")
    system bin/"deckc", "init", testpath/"demo.yaml", "--template", "arch"
    assert_path_exists testpath/"demo.yaml"
    system bin/"deckc", "check", testpath/"demo.yaml", "--json"
    (testpath/"slides.md").write("---\ntitle: Test\ntheme: swiss-light\n---\n# Hello\n- Item 1\n")
    system bin/"deckc", "build", testpath/"slides.md", "-o", testpath/"slides.pptx"
    assert_path_exists testpath/"slides.pptx"
  end
end
