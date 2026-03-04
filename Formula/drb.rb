class Drb < Formula
  desc "Douay-Rheims Bible — 73 books with Haydock Commentary from your terminal"
  homepage "https://ecclesiadev.com"
  url "https://github.com/ecclesia-dev/drb/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "PLACEHOLDER_SHA256"
  license "Unlicense"

  def install
    system "make", "install", "DESTDIR=", "PREFIX=#{prefix}"
  end

  test do
    assert_match "Douay-Rheims", shell_output("#{bin}/drb --help 2>&1", 0)
  end
end
