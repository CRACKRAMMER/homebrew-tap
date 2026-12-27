cask "omnireader" do
  arch arm: "aarch64", intel: "x64"

  version "2.2.1"
  sha256 arm:   "97d757fa6fe505ea94e1869633b5fa25c69efc64e9c0fc1395513995f8dc9c85",
         intel: "a4a29114b0ab8425f64806fbe400fde2f29c06b588146150f775d7c1f462586a"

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
