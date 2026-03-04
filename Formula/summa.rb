class Summa < Formula
  desc "Summa Theologica of St. Thomas Aquinas — 3,125 articles from your terminal"
  homepage "https://ecclesiadev.com"
  url "https://github.com/ecclesia-dev/summa/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "PLACEHOLDER_SHA256"
  license "CC0-1.0"

  def install
    system "make", "install", "DESTDIR=", "PREFIX=#{prefix}"
  end

  test do
    assert_match "Summa", shell_output("#{bin}/summa --help 2>&1", 0)
  end
end
