class Termdeck < Formula
  desc "Interactive theme control center for Ghostty and modern terminals"
  homepage "https://github.com/iCosiSenpai/termdeck"
  url "https://github.com/iCosiSenpai/termdeck/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "831d99bd30eef0367e2d6a98136a7d978c355a3b7ad31913c7e0cb439357ecfa"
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
