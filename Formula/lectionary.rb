class Lectionary < Formula
  desc "TLM Daily Mass Readings (1962 Missal) — 938 propers from your terminal"
  homepage "https://ecclesiadev.com"
  url "https://github.com/ecclesia-dev/lectionary/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "PLACEHOLDER_SHA256"
  license "Unlicense"

  depends_on "rust" => :build

  def install
    system "make", "install", "DESTDIR=", "PREFIX=#{prefix}"
  end

  test do
    assert_match "lectionary", shell_output("#{bin}/lectionary --help 2>&1", 0)
  end
end
