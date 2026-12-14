cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.113"
  sha256 arm:          "3e6aef085f5e1fcc57d5f23424b6177d3a2cf74e11416df8f2e9e2a517358841",
         intel:        "fb4b85dab2d2c3a05dd43f614ad0bd79aa52f31a1215414d4b91c022680facc2",
         arm64_linux:  "c5bc916f94865414fc40c22cd79127e0792424ecab8590f5ebb99d08350e392e",
         x86_64_linux: "2622a99cccda8eff8671c9adffc772f59d8449eee532878308bc4fb313b47e07"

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
