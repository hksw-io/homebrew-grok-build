cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.114"
  sha256 arm:          "9a00bdd2ec1df3b38bbaf0fe37b835797e6230131a3d2f4a39b67e88067b8583",
         intel:        "96785f04326c9892aaf11a1f3f56ff5e30df3bb3ac79b022280d20109e4c0aa0",
         arm64_linux:  "5f611f3880005ff1ff448292af2a9a2a955dbe07a29e91331797ae2b11858bc8",
         x86_64_linux: "f4fe43f66567d4997260958f77b7d8cb884182a0fc099e6c5ace178078999a36"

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
