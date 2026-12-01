cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.99"
  sha256 arm:          "068054ed66c6bba17559376f9ba86d821e9314ad4838babd9478f3322443f4af",
         intel:        "d33ef59c9b73325f14c24fb7327d7249ed2bd70784b9cc073cc3f274f6d76685",
         arm64_linux:  "c4c72dbb2ea83de8e0de95e1d527dbe8efc51c0f2a6d8600facdbac8c2021786",
         x86_64_linux: "70e9691f64be7b81b97f8da7f79029bd8813a549340b29bd2e858158a5add932"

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
