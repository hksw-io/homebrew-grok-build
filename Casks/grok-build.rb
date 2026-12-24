cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.120"
  sha256 arm:          "7a1cb47daff19f7472dc27304424f65ec07e686aa411ca47accf8f1a848cc898",
         intel:        "8d64ef6e213770fbe50bda1c36322952694f6c0a4f630c886acd59836566da86",
         arm64_linux:  "3b1754f3bcf58b46bcb7bf100951f6ccd57c82501c19e7135fa1ff7417adee3a",
         x86_64_linux: "f312e98bb6456587c440b5cacd400906119234c86d0915f8dee28a4a8eeaa8c4"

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
