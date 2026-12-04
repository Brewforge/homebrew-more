cask "openresearch" do
  version "0.2.32"
  sha256 "b934aacd7fdf6d78eea8be65f9fec78c1d1ec601f3f9f58d14d80a3dd6f1288b"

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
