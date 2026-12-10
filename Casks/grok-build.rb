cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.110"
  sha256 arm:          "008c72ae6a41741a31404ca2d3929707536d40e5e55373b5952b39f55f109c66",
         intel:        "e8040bdecf7245c1da000c07f165920fdbe09cd996c444af92721968612ee1ed",
         arm64_linux:  "12219837d77eeb9e3515cd4602ff69d2ba9f0abbca21bb06d9156f5653c0b393",
         x86_64_linux: "d40581475911ba1c4b513fbd5dfb37b44338e0d219e380234eb01dddaa1bd949"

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
