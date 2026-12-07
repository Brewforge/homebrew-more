class Shurl < Formula
  desc "Self-built short chain shortcut based on YOURLS"
  homepage "https://github.com/Mrered/yourlsh"
  url "https://github.com/Mrered/yourlsh/releases/download/v2.0.0/shurl.tar.gz"
  sha256 "ae374314f6e87415a008cb035237ba8fef3207bd240de70e783e9619a829227f"
  license "MIT"

  livecheck do
    url :homepage
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  # 上游只发一个 arm64 的预编译二进制（shurl.tar.gz 里是 Mach-O arm64），
  # 没有 x86_64 资产，也没有源码可编译。
  depends_on arch: :arm64

  def install
    bin.install "shurl"
  end

  test do
    system bin/"shurl", "-h"
  end
end
