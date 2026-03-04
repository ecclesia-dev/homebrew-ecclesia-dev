class Opus < Formula
  desc "Traditional Divine Office (1962) — 7 canonical hours from your terminal"
  homepage "https://ecclesiadev.com"
  url "https://github.com/ecclesia-dev/opus/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "PLACEHOLDER_SHA256"
  license "MIT"

  def install
    system "make", "install", "DESTDIR=", "PREFIX=#{prefix}"
  end

  test do
    assert_match "opus", shell_output("#{bin}/opus --help 2>&1", 0)
  end
end
