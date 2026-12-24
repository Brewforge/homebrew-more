# A cask, not a formula: upstream ships one pre-compiled binary per OS/arch, and
# a formula's `url`/`sha256` cannot be platform-specific without landing inside
# `on_*` blocks, which `brew bump-formula-pr` cannot rewrite (it only edits
# platform-agnostic stanzas). As a cask the same four artifacts are a first-class
# shape: one url template, one `sha256` with a value per platform, and
# `brew bump-cask-pr` updates all four.
cask "openresearch-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "-apple-darwin", linux: "-unknown-linux-musl"

  version "0.3.0"
  sha256 arm:          "a2c4305525bf5462824137d186b75992ca838ad2689019b5f63179df516ffad1",
         intel:        "d3434cab9bae281f4031e3be3b2b2212adc7b93f8390a751b3dc2c618a9b8e77",
         arm64_linux:  "5e75d46773ec35fdf37d90ea34061e39c1d2106318118fb1a2950acceeb88fee",
         x86_64_linux: "7ea255d16e8c4422b64112fffb2d3f6153b5ae0137c83c8c96e4eadda322b794"

  url "https://github.com/alphaXiv/OpenResearch/releases/download/v#{version}/openresearch-cli-#{arch}#{os}.tar.gz"
  name "OpenResearch CLI"
  desc "CLI for the OpenResearch local-first research agent workspace"
  homepage "https://openresearch.sh/"

  livecheck do
    url "https://github.com/alphaXiv/OpenResearch/releases"
    strategy :github_latest
  end

  # The archive keeps its platform in a top-level directory.
  binary "openresearch-cli-#{arch}#{os}/orx"
end
