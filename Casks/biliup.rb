cask "biliup" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.3.8"
  # Upstream stopped publishing a macOS x86_64 build in 1.3.6, so the cask is
  # arm64-only on macOS and keeps both Linux architectures.
  sha256 arm:          "49fd2c5c9aa32365838695310cb7892ce4c62be94bceb6e728abce4264789488",
         arm64_linux:  "b7750b66eaf801899a3b89a693efe62f09f492a72fafe265ff0fe3f4b6fe681d",
         x86_64_linux: "1dd2d1c6128923e11210328f3cc0d07d2360cc02d506358b06b8a8605f6a33e5"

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
