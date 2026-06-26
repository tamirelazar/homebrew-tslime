class Tslime < Formula
  desc "Lightweight terminal screensaver simulating slime mold growth patterns"
  homepage "https://github.com/tamirelazar/tslime"
  url "https://static.crates.io/crates/tslime/tslime-0.1.1.crate"
  sha256 "4c83f22944af64528584a7149dfc4c2aeac91ef38ff864a79189a95ea4776d7e"
  license "MIT"
  head "https://github.com/tamirelazar/tslime.git", branch: "master"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "tslime", shell_output("#{bin}/tslime --version")
  end
end
