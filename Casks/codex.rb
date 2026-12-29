cask "codex" do
  version "0.180.0-wmemz.3"
  sha256 "781f903819f271baffe45b2dabc05b3e4136fb503f3139ddafbcedbb8e41bfe9"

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
