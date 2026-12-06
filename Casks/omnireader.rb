cask "omnireader" do
  arch arm: "aarch64", intel: "x64"

  version "2.1.0"
  sha256 arm:   "a1577a1c128730f18e584b0b11135fbe03f5d3d9c48288d83f7922f07172e20c",
         intel: "458bc9f185f79f4a172ef8abbe9e0a27802e3a306c3ee01538f589edba83d2d7"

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
