cask "smartlanguage" do
  version "1.2"
  sha256 "1d5b44acc0ea4e203b96da1d8ed45c058d716159bbdcc701feb3a38ae135fa22"

  url "https://github.com/feihanwen/SmartLanguage/releases/download/v#{version}/SmartLanguage_v#{version}_arm64.dmg"
  name "SmartLanguage"
  desc "Smart input method auto-switcher for macOS with a Dynamic Notch HUD"
  homepage "https://github.com/feihanwen/SmartLanguage"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "SmartLanguage.app"

  zap trash: [
    "~/Library/Application Support/SmartLanguage",
  ]

  caveats <<~EOS
    If macOS blocks the first launch, run:
      xattr -cr /Applications/SmartLanguage.app

    After launching, grant Accessibility permission in:
      System Settings → Privacy & Security → Accessibility
  EOS
end
