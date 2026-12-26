cask "prismlink" do
  version "0.3.0"
  sha256 "20e1d46c6c14f6a2d281553864df011aa0cc1a0bfa57db2d0e59e9307c678309"

  url "https://github.com/CRACKRAMMER/PrismLink/releases/download/v#{version}/prismlink-v#{version}-macos-arm64.dmg"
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
    PrismLink requires macOS 12.3 or newer. After changing signing identities
    or upgrading an ad-hoc build, macOS may ask you to grant Accessibility
    and Screen Recording permissions again.

    To enable the virtual microphone, open the DMG and run ./install-hal-plugin.sh
    in Terminal as the PrismLink desktop user. This installs PrismLinkVirtualMic.driver,
    prepares its shared directory and briefly restarts CoreAudio.
  EOS
end
