class Termdeck < Formula
  desc "Interactive theme control center for Ghostty and modern terminals"
  homepage "https://github.com/iCosiSenpai/termdeck"
  url "https://github.com/iCosiSenpai/termdeck/archive/refs/tags/v0.5.5.tar.gz"
  sha256 "5c87cbbc5448549fb7ca69dfa33550a2f5cd1daba496f617051a68b385b68baa"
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
