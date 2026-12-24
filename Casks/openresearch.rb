cask "openresearch" do
  version "0.3.0"
  sha256 "053c220a01b86ad0aa4c761d0d54c53a48588b7e9b59bc77aac5a47cffb28403"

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
