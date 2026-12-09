cask "prismlink" do
  version "0.1.2"
  sha256 "e86b646ae58c1116046644db0e0d2b83ecbcd5552c13d14e06d496fe3482d8f3"

  url "https://github.com/CRACKRAMMER/PrismLink/releases/download/v#{version}/prismlink-macos-arm64.dmg"
  name "PrismLink"
  desc "Cross-platform competitive low-latency remote desktop & game streaming"
  homepage "https://github.com/CRACKRAMMER/PrismLink"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "PrismLink.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/PrismLink.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/com.crackrammer.prismlink",
    "~/Library/Application Support/PrismLink",
    "~/Library/Caches/com.crackrammer.prismlink",
    "~/Library/Preferences/com.crackrammer.prismlink.plist",
    "~/Library/Saved Application State/com.crackrammer.prismlink.savedState",
  ]

  caveats <<~EOS
    PrismLink.app is signed with a persistent code-signing certificate so macOS
    Accessibility & Screen Recording permissions survive upgrades. If you upgraded
    from an older ad-hoc build, grant Accessibility once (the app automatically
    clears the stale TCC entry when you click "Grant Accessibility").

    To enable the full-duplex CoreAudio virtual microphone on macOS Host, open the DMG
    and run install-hal-plugin.sh to install PrismLinkVirtualMic.driver.
  EOS
end
