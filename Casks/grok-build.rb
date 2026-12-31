cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "2.0.33"
  sha256 arm:          "16be179f7689870ebc29c79ef0af3952036c3cdc816cea7f86e1a236400b285b",
         intel:        "352d44a3bf83aa1b69eeb6c95c69827ba707373a8df82bee06fbcde5d0aaa2db",
         arm64_linux:  "4c32a1b9897ace0648b47711008e884cb3a767c88fe31f8a1fcf39dbe06e0c07",
         x86_64_linux: "92c9800a80e115411683a33a58d1ffd143a5bf3d6b0af4c690662f6d36f4e800"

  url "https://x.ai/cli/unified-alpha/agent-host-#{version}-#{os}-#{arch}"
  name "Grok Build"
  desc "Extensible coding agent for the terminal"
  homepage "https://grok.com/product/build"

  livecheck do
    url "https://x.ai/cli/unified-alpha/latest"
    regex(/^v?(\d+(?:\.\d+)+(?:-[a-z0-9_]+(?:\.[a-z0-9_]+)*)?)$/i)
  end

  binary "agent-host-#{version}-#{os}-#{arch}", target: "grok"
  binary "agent-host-#{version}-#{os}-#{arch}", target: "agent"
  binary "agent-host-#{version}-#{os}-#{arch}", target: "agent-host"
  generate_completions_from_executable "agent-host-#{version}-#{os}-#{arch}", "completions", base_name: "grok"

  zap rmdir: "~/.grok"
end
