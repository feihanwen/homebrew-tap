cask "smartlanguage" do
  version "1.2.2"
  sha256 "2c82fa02e9a6a5daa309ff481b330b5f610354a8b76ed19472768f3967dd5dec"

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
