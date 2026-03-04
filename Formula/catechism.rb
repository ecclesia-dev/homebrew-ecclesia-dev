class Catechism < Formula
  desc "Baltimore Catechism No. 3 — 421 questions & answers from your terminal"
  homepage "https://ecclesiadev.com"
  url "https://github.com/ecclesia-dev/catechism/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "PLACEHOLDER_SHA256"
  license "MIT"

  def install
    system "make", "install", "PREFIX=#{prefix}"
  end

  test do
    assert_match "Baltimore Catechism", shell_output("#{bin}/catechism --help 2>&1", 0)
  end
end
