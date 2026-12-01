class Hexinsuyangsummary < Formula
  desc "核心素养汇总工具"
  homepage "https://github.com/Mrered/Gobin"
  url "https://github.com/Mrered/Gobin/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "4960dc0dc69521ed6e7bb3caf50561d7cd5957b2be803ea36262afafebba4906"
  license "MIT"
  head "https://github.com/Mrered/Gobin"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/hexinsuyangsummary"
  end

  test do
    # The tool has no `-v`; it exits 2 with an undefined-flag error.
    assert_match "核心素养汇总工具", shell_output("#{bin}/hexinsuyangsummary -h")
  end
end
