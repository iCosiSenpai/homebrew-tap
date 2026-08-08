class Termdeck < Formula
  desc "Interactive theme control center for Ghostty and modern terminals"
  homepage "https://github.com/iCosiSenpai/termdeck"
  url "https://github.com/iCosiSenpai/termdeck/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "ea90cca2f3a6a90730bab13fcfeff6da15b8e09e5324136f615324ef79b9f4f7"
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
