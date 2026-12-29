cask "codex" do
  version "0.180.0-wmemz.2"
  sha256 "6ac322b1352341fffe5c8b91e6fe3c1ca042cb5d5cadfa1ec6093c48b8c4d079"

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
