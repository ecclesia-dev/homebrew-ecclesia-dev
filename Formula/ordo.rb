class Ordo < Formula
  desc "1962 Roman Rite liturgical calendar for the terminal"
  homepage "https://ecclesiadev.com"
  url "https://github.com/ecclesia-dev/ordo/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "PLACEHOLDER_SHA256"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match(/\d{4}-\d{2}-\d{2}/, shell_output("#{bin}/ordo"))
  end
end
