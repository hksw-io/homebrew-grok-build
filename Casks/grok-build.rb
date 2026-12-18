cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.117"
  sha256 arm:          "a0a517d49790acc4001ac7ca8a32f5eb68f1d0d3950e67624b83bfa324944509",
         intel:        "d9fa5ef94ea79abb71c2e50ba3365e288c434ae6e9c5df28284ecfc436fcdc67",
         arm64_linux:  "8cd51dfb76e4946865f057c6704a687e94583f769d00db6a1c399a47807846e5",
         x86_64_linux: "9cdc96b6b450d07fdf90c10bbbaa907e149c2aec5f16255a67f4fab897a0e96a"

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
