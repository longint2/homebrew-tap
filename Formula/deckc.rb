class Deckc < Formula
  desc "Agent-native headless PPT compiler with deterministic layout linting"
  homepage "https://github.com/longint2/deckc"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/longint2/deckc/releases/download/v0.2.0/deckc-macos-arm64"
      sha256 "58b28c85ab18d1d9d17761ec4c31a052249375d07940f400187abf5281dc29fc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/longint2/deckc/releases/download/v0.2.0/deckc-linux-x86_64"
      sha256 "2ab09a2ad0ffec7e6b6eb5f7ba2f2b223fc26b9f7e6f71fa7d7e0af6012b0e15"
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
