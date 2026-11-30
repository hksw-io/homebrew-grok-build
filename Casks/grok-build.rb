cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.95"
  sha256 arm:          "ef3855ce1555842d73099d51cd8d16851118ce07a36007ff8f911469b14d23f8",
         intel:        "dbfd17c6e5398eedbad7af21539c716ec4910f4aaeb1b5d505257398301b6e40",
         arm64_linux:  "58fe24ef58fe48043e6834f432fbbed8fac5103419a539fa99cd574d66ce4897",
         x86_64_linux: "8ef02d49cd362871beebfbca5fbdddaf374afcae0badd234a51f8300bccfec34"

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
