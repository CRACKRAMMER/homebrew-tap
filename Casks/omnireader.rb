cask "omnireader" do
  arch arm: "aarch64", intel: "x64"

  version "2.1.3"
  sha256 arm:   "09b387590db9287339dd8c73e8c5bec81c82eeab598d27ca004803dad2fee7c1",
         intel: "5032839ad59bfcff10b096728904350e71a140b210d9ec1f6182a23c5af2a18a"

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
