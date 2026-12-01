cask "biliup" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.3.6"
  # Upstream stopped publishing a macOS x86_64 build in 1.3.6, so the cask is
  # arm64-only on macOS and keeps both Linux architectures.
  sha256 arm:          "b170cfa139cdfdc131fcbae30c61354964bf576765efecb2a73cfd00a399227d",
         arm64_linux:  "c5348405bfc59c2e5effc7df9d39cf911aa384e7e33e06768944936e1ac451c8",
         x86_64_linux: "971349a823e0ba4d4e29164d276624ef848d4c7403d5c2caa7a03bdbb794e9f1"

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
