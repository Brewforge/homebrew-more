cask "easytier-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "2.7.2"
  sha256 arm:          "03f862277038030a58b875c2d091a3933727669bc1ad1ec77dda90bd15ccf9ab",
         intel:        "e9b7faff2c159d5a50d4a14c276f9115931d368df1950e717bca9895276f4797",
         arm64_linux:  "61e122eb92a778f8128629ebf4e606ba9f16adf1ca734e0b8a120cef0cd22234",
         x86_64_linux: "5778924eea15fc83f5019cbc26f578bb7d20e9e597c9306244d3561304b1329f"

  url "https://github.com/EasyTier/EasyTier/releases/download/v#{version}/easytier-#{os}-#{arch}-v#{version}.zip"
  name "EasyTier"
  desc "Simple, decentralized mesh VPN with WireGuard support"
  homepage "https://easytier.cn/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "easytier-#{os}-#{arch}/easytier-cli"
  binary "easytier-#{os}-#{arch}/easytier-core"
  binary "easytier-#{os}-#{arch}/easytier-web"
  binary "easytier-#{os}-#{arch}/easytier-web-embed"
end
