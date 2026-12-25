cask "smartlanguage" do
  version "1.2.3"
  sha256 "d245e9ee5ab8491ba555f3bf829927cbd88d0d0efafa9c65e98e9e4398e90c80"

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
