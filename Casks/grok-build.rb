cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.107"
  sha256 arm:          "ad2fdadc74185186d82b29a650b97ab1d5190ccb83039ff50bd4aa5c25693ec4",
         intel:        "773dc272e2d840e3825964fd4ceb1b6bfd3e4a74fea9bcc7ebfe8a47f915292d",
         arm64_linux:  "692b45b5c6e2768609beb0a69eb718bf6c95e2465f763a0d9462cb993633c3ab",
         x86_64_linux: "55df5ce5c08fbd10570c8e7a8747ce4c649f51fe87e6235f7d74bcfd009f09ea"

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
