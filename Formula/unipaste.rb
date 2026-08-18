class Unipaste < Formula
  desc "Suckless zero-dependency POSIX universal rich text and clipboard converter"
  homepage "https://github.com/riccivr/unipaste"
  url "https://github.com/riccivr/unipaste/releases/download/v1.1.0/unipaste-1.1.0.tar.gz"
  sha256 "75b1a23b12bf05af8287c1077d0479a2465318cb1c75ab35656c825f48d50efb"
  license "MIT"

  def install
    system "make", "PREFIX=#{prefix}", "install"
  end

  test do
    assert_match "Hello World", pipe_output("#{bin}/unipaste", "<p>Hello World</p>")
  end
end
