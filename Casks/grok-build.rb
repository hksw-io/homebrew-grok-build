cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.102"
  sha256 arm:          "f36ccbe7296519117a8d305cb5afb556cb909669b315f420a06ef798d2704976",
         intel:        "1d89629635f6db44858501002fe9dee76e2bf74bce6beab73c7b914e3ef9c838",
         arm64_linux:  "f64f8d6f78443b5a384b47431033d7988a23a016b42b1c4dd1ab94b0689a10d4",
         x86_64_linux: "dc44fe2cb6dd2e4f6c158cd417d3eae950bcab6cb0114ffc855f1f4b93eab293"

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
