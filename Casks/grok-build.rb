cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.118"
  sha256 arm:          "ad5ba302dea367f6551f4ea161dbff41fe9a04d7d132a45b9870e8b92bcf8dc6",
         intel:        "5b5aa336530f0b7a26e596b648c7053980d4b35a2a49f8517f856dc007bd724f",
         arm64_linux:  "e84bb8ae0604ee274cd60273c05f84b6c6d27feaaa2880d0de330717a4a5caeb",
         x86_64_linux: "2e4ab8c9caa6d2d052b4abb25bbb26342b919f113c869da41b078f9a310f6db3"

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
