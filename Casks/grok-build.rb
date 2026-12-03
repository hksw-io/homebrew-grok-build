cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.103"
  sha256 arm:          "28f7f5242803bedb9240c7d6484f2f3ea45f5869448852b5cf3c9297e5f796cd",
         intel:        "ff8bf74874ae62047aa52e1cd5035ee8efd384feb75a773aba24869b0a4616ff",
         arm64_linux:  "cbaa802f7bcf232493ab3f1b44e1d87d47a67007c6b1d0e0786423e0dc54da19",
         x86_64_linux: "dd48f718403f7fbdfad0968a949ebb0cfe66a51a33abaa6e892d6ba878844058"

  url "https://x.ai/cli/grok-#{version}-#{os}-#{arch}"
  name "Grok Build"
  desc "Extensible coding agent for the terminal"
  homepage "https://x.ai/build", browsed: "2026-08-13"

  livecheck do
    url "https://x.ai/cli/alpha"
    regex(/^v?(\d+(?:\.\d+)+(?:-[a-z0-9_]+(?:\.[a-z0-9_]+)*)?)$/i)
  end

  binary "grok-#{version}-#{os}-#{arch}", target: "grok"
  binary "grok-#{version}-#{os}-#{arch}", target: "agent"
  generate_completions_from_executable "grok-#{version}-#{os}-#{arch}", "completions", base_name: "grok"

  zap rmdir: "~/.grok"
end
