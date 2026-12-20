cask "prismray" do
  version "2.0.2"
  sha256 "f3bcc1be546d1891fc7d35ac402d3dfb71693ac30059d4e23964f30290963516"

  url "https://github.com/CRACKRAMMER/PrismRay/releases/download/v#{version}/prismray-v#{version}-macos-arm64-full.dmg"
  name "PrismRay"
  desc "Cross-platform dual-core proxy client (Full edition with bundled sing-box & Xray)"
  homepage "https://github.com/CRACKRAMMER/PrismRay"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"
  conflicts_with cask: "prismray-lite"

  app "PrismRay.app"

  zap trash: [
    "~/Library/Application Support/prismray",
    "~/Library/Caches/com.crackrammer.prismray",
    "~/Library/Preferences/com.crackrammer.prismray.plist",
    "~/Library/Saved Application State/com.crackrammer.prismray.savedState",
    "~/Library/WebKit/com.crackrammer.prismray",
  ]

  caveats <<~EOS
    PrismRay is an open-source release without Apple Developer ID notarization.
    If macOS Gatekeeper blocks the first launch, run:
      xattr -dr com.apple.quarantine "/Applications/PrismRay.app"
    Or install directly with:
      brew install --cask --no-quarantine CRACKRAMMER/tap/prismray
  EOS
end
