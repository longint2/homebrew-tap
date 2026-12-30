class Deckc < Formula
  desc "Agent-native headless PPT compiler with deterministic layout linting"
  homepage "https://github.com/longint2/deckc"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/longint2/deckc/releases/download/v0.3.0/deckc-macos-arm64"
      sha256 "d0145ee9e509d3cf1de5dfe179d7e62666fe7311c38e7428d86a8f17d0c280d8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/longint2/deckc/releases/download/v0.3.0/deckc-linux-x86_64"
      sha256 "d6f6f26f67d966660def0cca80081abe56db321504643184fabebba681a6845e"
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
    assert_match "deckc", shell_output("#{bin}/deckc --version")
    assert_match "deck:", shell_output("#{bin}/deckc schema")
    system bin/"deckc", "init", testpath/"demo.yaml"
    assert_path_exists testpath/"demo.yaml"
    system bin/"deckc", "check", testpath/"demo.yaml", "--json"
  end
end
