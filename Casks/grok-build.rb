cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.119"
  sha256 arm:          "6d7b3d07ae1310376904a4c00e75c4844da7b82c357460f19329bceb56eeb6f9",
         intel:        "c3a8f33d7cb136e785cae47b25d49bfb881ae5f1aaadcbd11e7f4b21304ce9fb",
         arm64_linux:  "537a2ab2f75fa569e495521dc36764db5d481aa7cb29ce9a95738f0eab610a66",
         x86_64_linux: "8cc80280595edd2477f1530e865697879bb7546eb7a57de50f2ccd7ce55fb0f9"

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
