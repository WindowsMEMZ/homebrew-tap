cask "codex" do
  version "0.180.0-wmemz.4"
  sha256 "b88062e58ab0a423c7260b7232d07732ed2d6527dfe95bf77c1e000627d15ab8"

  url "https://github.com/WindowsMEMZ/codex/releases/download/rust-v#{version}/codex-aarch64-apple-darwin.zip"
  name "Codex"
  desc "Unofficial WindowsMEMZ build of Codex CLI for Apple Silicon"
  homepage "https://github.com/WindowsMEMZ/codex"

  livecheck do
    skip "Updated after verified WindowsMEMZ releases"
  end

  depends_on arch: :arm64
  depends_on :macos

  binary "codex-aarch64-apple-darwin", target: "codex"
end
