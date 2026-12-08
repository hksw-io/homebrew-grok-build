cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.108"
  sha256 arm:          "dd7f40889a2195817131f88847ac75f1be701a371d6c3bd58a61bc77aaac37f1",
         intel:        "58b8167739e563f392097805179028101e002f925169b385539dcf38b682fd11",
         arm64_linux:  "6390aa4258a7be542b41b9ec80c6cf73b9e9979e695e5404a53bd0ef707e3d33",
         x86_64_linux: "f144671fd71de6bd77a62ce489802b992ebab148a55887f037b80da77382b0bb"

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
