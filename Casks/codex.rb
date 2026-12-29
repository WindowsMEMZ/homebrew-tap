cask "codex" do
  version "0.180.0-wmemz.5"
  sha256 "e14d50e86075190729298b592633d680ff428ba8de0842f7a938b9066ce9de37"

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
