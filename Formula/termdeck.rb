class Termdeck < Formula
  desc "Interactive theme control center for Ghostty and modern terminals"
  homepage "https://github.com/iCosiSenpai/termdeck"
  url "https://github.com/iCosiSenpai/termdeck/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "5e6cfb591ba66728029558bb21bc170c70a3a55734a272eb24faa5b3c7ce21d9"
  license "MIT"
  head "https://github.com/iCosiSenpai/termdeck.git", branch: "main"

  depends_on "node"

  def install
    libexec.install "assets", "bin", "src", "themes", "package.json"
    bin.install_symlink libexec/"bin/termdeck.js" => "termdeck"
  end

  test do
    output = shell_output("#{bin}/termdeck --help")
    assert_match "Open the interactive control center", output
    assert_match "termdeck apply", output
  end
end
