cask "clipdeck" do
  version "1.3.0"
  sha256 "27c31440e5e3aa729fb3ef119a5a1624943003180717ccf53a5eaf93b9b25141"

  url "https://clipdeck-mac.vercel.app/downloads/ClipDeck.dmg"
  name "ClipDeck"
  desc "Native, privacy-first clipboard manager for macOS"
  homepage "https://clipdeck-mac.vercel.app/"

  depends_on macos: :ventura

  app "ClipDeck.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/ClipDeck.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/ClipboardManager",
    "~/Library/Preferences/com.clipdeck.app.plist",
  ]
end
