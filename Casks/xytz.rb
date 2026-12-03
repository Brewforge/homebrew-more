cask "xytz" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.9.4"
  sha256 arm:          "1f050478ca8bb173752448d99d78abf3dcd69f6c3db582b74d7e92c0ce86af66",
         x86_64:       "4fab69254fc4571e3cc5c70ecb76806eb18f6b424d173fdc80f1831417a14756",
         arm64_linux:  "dae16f653b16101fe31c70dcf9d3bcc288f89d4e5a6d27b6c8952de93d476c16",
         x86_64_linux: "313d7aa7011525dc7071c2e522c21d0fb92b79cb6772e6c38d89c943846e43ed"

  url "https://github.com/xdagiz/xytz/releases/download/v#{version}/xytz-v#{version}-#{os}-#{arch}.tar.gz"
  name "xytz"
  desc "Beautiful TUI YouTube Downloader app"
  homepage "https://github.com/xdagiz/xytz"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "xytz"
end
