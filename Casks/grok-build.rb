cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "2.0.32"
  sha256 arm:          "939acf3b0a8c8c325d48d914843a282278038ecc4382445d66af791cad01d48c",
         intel:        "b7ddcecccd1729abda4e2ad5727c98ede15522346577341ab3939c6b7f462afd",
         arm64_linux:  "d3a7f88fdbdd51ca02bc6be86af91610a8a689db01ee432ea78b0b55402fcbbe",
         x86_64_linux: "98865aa76d10ebe236764821e83b8651dc4f5ef9c3dce2ebd4eb3ab86ac4e373"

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
