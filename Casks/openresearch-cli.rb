# A cask, not a formula: upstream ships one pre-compiled binary per OS/arch, and
# a formula's `url`/`sha256` cannot be platform-specific without landing inside
# `on_*` blocks, which `brew bump-formula-pr` cannot rewrite (it only edits
# platform-agnostic stanzas). As a cask the same four artifacts are a first-class
# shape: one url template, one `sha256` with a value per platform, and
# `brew bump-cask-pr` updates all four.
cask "openresearch-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "-apple-darwin", linux: "-unknown-linux-musl"

  version "0.2.32"
  sha256 arm:          "e41ef890fa0aad9a6bc8022244a4ecc690af52fad0a588b0eac405f93f356f58",
         intel:        "9df02d24370df7333f9dbcce2ef61f5c09cb2defaae8dd206aeb9fefff3b5c5d",
         arm64_linux:  "f2651c255f968a4b2aa9f8232328f915b05d2aa0a4e31fe40647d88f434d7977",
         x86_64_linux: "7e271516bd638bfaab8b01a6ff8dec091357fae07a318d5599dc8a1f40fadb6f"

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
