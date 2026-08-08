class Termdeck < Formula
  desc "Interactive theme control center for Ghostty and modern terminals"
  homepage "https://github.com/iCosiSenpai/termdeck"
  url "https://github.com/iCosiSenpai/termdeck/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "b412613033fd4e5dcdd0ceb29b00ddf926107bfa2f1ad71529ded85be0a34658"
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
