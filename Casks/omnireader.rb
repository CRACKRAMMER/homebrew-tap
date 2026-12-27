cask "omnireader" do
  arch arm: "aarch64", intel: "x64"

  version "2.2.0"
  sha256 arm:   "78478dd5a0c01a2fe83a44b943686a4aaab1a7c4caa062e9147017eef0056089",
         intel: "f32d82e6b31d8e7f0212ab63eaee448186d80a0bcb8a73b8702e0796d77efa86"

  url "https://github.com/CRACKRAMMER/OmniReader/releases/download/v#{version}/OmniReader_#{version}_#{arch}.dmg"
  name "OmniReader"
  desc "Local-first Warm Paper Study cross-platform e-book reader (TXT, Markdown, EPUB, PDF)"
  homepage "https://github.com/CRACKRAMMER/OmniReader"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "OmniReader.app"

  zap trash: [
    "~/Library/Application Support/com.crackrammer.omnireader",
    "~/Library/Application Support/OmniReader",
    "~/Library/Caches/com.crackrammer.omnireader",
    "~/Library/Preferences/com.crackrammer.omnireader.plist",
    "~/Library/Saved Application State/com.crackrammer.omnireader.savedState",
    "~/Library/WebKit/com.crackrammer.omnireader",
  ]

  caveats <<~EOS
    OmniReader is an open-source release without Apple Developer ID notarization.
    If macOS Gatekeeper blocks the first launch, run:
      xattr -dr com.apple.quarantine "/Applications/OmniReader.app"
    Or install directly with:
      brew install --cask --no-quarantine CRACKRAMMER/tap/omnireader
  EOS
end
