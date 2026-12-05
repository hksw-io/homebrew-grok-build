cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.105"
  sha256 arm:          "828609deb1e452f410cfeaa1e1de8c90e2e3fe16ca7f9468f0703bc5c4c856b2",
         intel:        "d74f93609a825d958ec14aef96f06d1b8f014780b5dcf481d93df199c3899664",
         arm64_linux:  "fd0bc421deb74f6dc318b37dd1f3919197c1a7acdb4cd56c004e7768b277966a",
         x86_64_linux: "3d7b91dc084e6718a3039402d59c1c19103ac605a44232343adab38598e8d28f"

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
