cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.111"
  sha256 arm:          "6131452e18d009964a538f7070963cfe2199c78d3456f87cc1d4cfb94b885bcf",
         intel:        "55e0863a0f624256722a470f950efeb7d98bedf776d6422e8240a7f6cade3345",
         arm64_linux:  "0ad5520e6eca3f5aacae5e3ac8ceacf00c1e3e6f2e539e6b1773adc7a067790c",
         x86_64_linux: "14534117ad379aa51756ebafc65916b5f9010e5b3d60ad96e5e12d8468ded1ec"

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
