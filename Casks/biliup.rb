cask "biliup" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.5.1"
  # Upstream stopped publishing a macOS x86_64 build in 1.3.6, so the cask is
  # arm64-only on macOS and keeps both Linux architectures.
  sha256 arm:          "538ed573e478f92b764d7000b1e36b08d1f7803cff6257725b51115b13126edd",
         arm64_linux:  "c4ecc70b138d47ac03838d25b8f8e0d32a64c203b088d463aab7c61cebcc2559",
         x86_64_linux: "15c63852b893b7ed2051ca945be78b362e4456df4a36d612d806275f7f6536dd"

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
