cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.106"
  sha256 arm:          "3ee7ba24e3c1b8252882d5ccd4e30c3b0d0c245527266f81447a1ba20e80ae42",
         intel:        "2dfc822e957803ccd70e5836fb74fef2b79f3aba4f232f333a6bfae631581644",
         arm64_linux:  "235612a56544557bef8cac1b4384a1c17e817df857e640f3f945a2d848fdec13",
         x86_64_linux: "73e6e0dcb737e85ead1f463073fae12662262493e4bbc4df5368042ae0bfa1cd"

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
