class Pray < Formula
  desc "Catholic prayers from your terminal — Rosary, Angelus, and devotions"
  homepage "https://ecclesiadev.com"
  url "https://github.com/ecclesia-dev/pray/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "PLACEHOLDER_SHA256"
  license :public_domain

  def install
    system "make", "install", "DESTDIR=", "PREFIX=#{prefix}"
  end

  test do
    assert_match "pray", shell_output("#{bin}/pray --help 2>&1", 0)
  end
end
