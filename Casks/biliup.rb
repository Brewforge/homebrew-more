cask "biliup" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.3.7"
  # Upstream stopped publishing a macOS x86_64 build in 1.3.6, so the cask is
  # arm64-only on macOS and keeps both Linux architectures.
  sha256 arm:          "946e1bd11102b4658afc301e54b37b89291c47928aa6862cb8683d07e4ab7a85",
         arm64_linux:  "2710baa72d5a92cbe23c8fdd75275daa7ed989c6d776a9654313f26fa6f986b4",
         x86_64_linux: "79cf3d1171c0b9c4ec3fa8913709c5868def7268caf68763fe8b5d9626c4814b"

  on_macos do
    depends_on arch: :arm64
  end

  url "https://github.com/biliup/biliup/releases/download/v#{version}/biliupR-v#{version}-#{arch}-#{os}.tar.xz"
  name "biliupR"
  desc "哔哩哔哩命令行投稿和视频下载工具"
  homepage "https://biliup.github.io/biliup/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "biliupR-v#{version}-#{arch}-#{os}/biliup", target: "biliup"
end
