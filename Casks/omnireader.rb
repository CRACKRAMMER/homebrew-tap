cask "omnireader" do
  arch arm: "aarch64", intel: "x64"

  version "2.1.4"
  sha256 arm:   "39ec9f958720e7d5f8f95a6e60750e4fce2c5472dd7a1701c5bde205a5c76bfe",
         intel: "2b495150bc5ab779bedadb69d55fb6aa10e6ed6518bcd3cb4b6804e9b26a5e92"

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
