cask "openresearch" do
  version "0.2.31"
  sha256 "4b62bd68bbf6b6ae4075d83a541ffa06a6586cb083e2bd08709d5f840789ea49"

  url "https://github.com/alphaXiv/OpenResearch/releases/download/v#{version}/OpenResearch.dmg"
  name "OpenResearch"
  desc "Local-first harness and workspace for research agents"
  homepage "https://openresearch.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "OpenResearch.app"

  uninstall quit: "org.alphaxiv.openresearch"

  zap trash: [
    "~/.cache/openresearch",
    "~/.config/openresearch",
    "~/.local/share/openresearch",
  ]
end
