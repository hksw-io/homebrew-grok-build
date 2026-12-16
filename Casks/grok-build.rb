cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.115"
  sha256 arm:          "e9d00b26f9578cbc39be9bbae6431c32b97b867556b1a8b64152fe40b14afeeb",
         intel:        "9ec0bc7c4183b19f6f8f14c0fe07bd0700b2933e1a4ba53e85a105c84c6c09e0",
         arm64_linux:  "e2b704f35df1d954b0eeb7561d6c0aa7ca039d3f0afa4220ab4d1acc88cf387b",
         x86_64_linux: "fe2545711127d4f8690e849dd33afc606c91275ac89726709103039377332b72"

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
