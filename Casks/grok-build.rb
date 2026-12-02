cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.101"
  sha256 arm:          "69daa91f0acfd036a4ac9f1d8e4e582765d03ae1edd9379f4b1c1d21fec049d9",
         intel:        "ab752ccdaff235d45101707e252520177c43006b9001163297ee59db0360cf94",
         arm64_linux:  "0e25e217a50297afc65b0b04d79469f5a86d535b8aefd7695f9b48cdf2c746b5",
         x86_64_linux: "715b1e455b2f9b5c08eb6dcd919a38e617b030b26fa5f45ce85bff2d0fba8bdd"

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
