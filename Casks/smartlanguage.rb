cask "smartlanguage" do
  version "1.1"
  sha256 "dfa4f870df9549ac68f9daeb94b9f6e34d962083efac58a0d0579259da8b6ae3"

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
