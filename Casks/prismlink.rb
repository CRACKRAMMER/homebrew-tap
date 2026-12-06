cask "prismlink" do
  version "0.1.0"
  sha256 "436fb634ded1b9f1ef3a08452b1673ea91c87e7cf8755356ac4991b3cd95f1b7"

  url "https://github.com/CRACKRAMMER/PrismLink/releases/download/v#{version}/prismlink-macos-arm64.dmg"
  name "PrismLink"
  desc "Cross-platform competitive low-latency remote desktop & game streaming"
  homepage "https://github.com/CRACKRAMMER/PrismLink"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "PrismLink.app"

  zap trash: [
    "~/Library/Application Support/com.crackrammer.prismlink",
    "~/Library/Application Support/PrismLink",
    "~/Library/Caches/com.crackrammer.prismlink",
    "~/Library/Preferences/com.crackrammer.prismlink.plist",
    "~/Library/Saved Application State/com.crackrammer.prismlink.savedState",
  ]

  caveats <<~EOS
    If macOS Gatekeeper blocks unsigned/ad-hoc launches, run:
      xattr -dr com.apple.quarantine "/Applications/PrismLink.app"
    Or install with:
      brew install --cask --no-quarantine CRACKRAMMER/tap/prismlink

    To enable the full-duplex CoreAudio virtual microphone on macOS Host, open the DMG
    and run install-hal-plugin.sh to install PrismLinkVirtualMic.driver.
  EOS
end
