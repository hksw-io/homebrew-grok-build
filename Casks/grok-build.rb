cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.121"
  sha256 arm:          "b4d6c57a65a98e839882b7487e9c4bada29ab6f3a29dfe689180c8a5e2130010",
         intel:        "9356d0c7059303505bdf58b435d4adafc0a4d79a23eb78238ec6611bcd015e4e",
         arm64_linux:  "ba7d499d0c5fad5f1d4747403553c07f1617572133799a10c848896d13be595b",
         x86_64_linux: "b48a03c0a62215091e2088eaa7c4bb3d77ce56b6b6509d2d308edb936a839374"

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
