class Clipbridge < Formula
  desc "Universal clipboard bridge and background daemon powered by unipaste"
  homepage "https://github.com/riccivr/clipbridge"
  url "https://github.com/riccivr/clipbridge/releases/download/v1.1.0/clipbridge-1.1.0.tar.gz"
  sha256 "353352a3c2109f1425cf788d749e946836abb5db5e06c73f70bfbb86a1c3347d"
  license "MIT"

  def install
    system "make", "PREFIX=#{prefix}", "install"
  end

  service do
    run [opt_bin/"clipbridge", "-w"]
    keep_alive true
    run_type :immediate
  end

  test do
    assert_match "clipbridge-1.1.0", shell_output("#{bin}/clipbridge -v")
  end
end
