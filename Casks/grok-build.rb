cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.109"
  sha256 arm:          "e6be4c60c02c64ca6c0c47ce688c37c79e11e1c284e577599b09c5e152eb135c",
         intel:        "cac6a2c43fd75cf736631791deebad351b69f70e2ab3ac849a2c7c3c0dcdf0ff",
         arm64_linux:  "b57e4c450b2e0b0708d2e5390a36b9c7b49c14481d6fbfad5c8062bb785153d1",
         x86_64_linux: "ee9a09da769833830ee4faf2b0544ccde0f3168a6e24103048ee1010aca6aca1"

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
