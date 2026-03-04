class Martyrology < Formula
  desc "Roman Martyrology (1962) — daily saints & martyrs from your terminal"
  homepage "https://ecclesiadev.com"
  url "https://github.com/ecclesia-dev/martyrology/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "PLACEHOLDER_SHA256"
  license "Unlicense"

  def install
    system "make", "install", "DESTDIR=", "PREFIX=#{prefix}"
  end

  test do
    assert_match "Martyrology", shell_output("#{bin}/martyrology --help 2>&1", 0)
  end
end
