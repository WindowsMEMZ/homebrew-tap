cask "codex" do
  version "0.180.0"
  sha256 "5e3c6fe44f93d305fa5c419d9eadca173d2c012859f5ca125fa4ff421e6ebbda"

  url "https://github.com/WindowsMEMZ/codex/releases/download/rust-v#{version}/codex-aarch64-apple-darwin.zip"
  name "Codex"
  desc "Unofficial WindowsMEMZ build of Codex CLI for Apple Silicon"
  homepage "https://github.com/WindowsMEMZ/codex"

  livecheck do
    skip "Updated after verified WindowsMEMZ releases"
  end

  depends_on :macos
  depends_on arch: :arm64

  binary "codex-aarch64-apple-darwin", target: "codex"
end
