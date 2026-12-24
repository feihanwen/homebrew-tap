cask "smartlanguage" do
  version "1.0"
  sha256 "591abe9834a713f9ed87dd1e1891c99646c00f080c17aebbd1ba11fd301d0a91"

  url "https://github.com/feihanwen/SmartLanguage/releases/download/v#{version}/SmartLanguage_v#{version}_arm64.dmg"
  name "SmartLanguage"
  desc "Smart input method auto-switcher for macOS with a Dynamic Notch HUD"
  homepage "https://github.com/feihanwen/SmartLanguage"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "SmartLanguage.app"

  zap trash: [
    "~/Library/Application Support/SmartLanguage",
  ]

  caveats <<~EOS
    If macOS blocks the first launch, install with --no-quarantine or run:
      xattr -cr /Applications/SmartLanguage.app

    After launching, grant Accessibility permission in:
      System Settings → Privacy & Security → Accessibility
  EOS
end
