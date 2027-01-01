class Deckc < Formula
  desc "Agent-native headless PPT compiler with deterministic linting & built-in MCP server"
  homepage "https://github.com/longint2/deckc"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/longint2/deckc/releases/download/v0.4.0/deckc-macos-arm64"
      sha256 "ee3a84df03ac5afff6f86d98467f7198e9e080099de82aeee571b228f506da4e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/longint2/deckc/releases/download/v0.4.0/deckc-linux-x86_64"
      sha256 "1774606d050e36f22f8c0c56c679191365d83a1e8dcd702d2a615da39e0da3ac"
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
    assert_match "0.4.0", shell_output("#{bin}/deckc --version")
    assert_match "deck:", shell_output("#{bin}/deckc schema")
    assert_match "earnings", shell_output("#{bin}/deckc templates")
    system bin/"deckc", "init", testpath/"demo.yaml", "--template", "arch"
    assert_path_exists testpath/"demo.yaml"
    system bin/"deckc", "check", testpath/"demo.yaml", "--json"
  end
end
