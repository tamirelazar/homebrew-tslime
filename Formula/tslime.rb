class Tslime < Formula
  desc "Lightweight terminal screensaver simulating slime mold growth patterns"
  homepage "https://github.com/tamirelazar/tslime"
  url "https://static.crates.io/crates/tslime/tslime-0.1.0.crate"
  sha256 "5df9fab440789b7090389d37e9533e97af0eecf5f9cc8edc863ea4aba14932c9"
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
