cask "clipdeck" do
  version "1.5.1"
  sha256 "cb1db0af3c6ec2d12603f022a922d7118dd08477ef71c85b4baf516ce7b0d24e"

  url "https://clipdeck-mac.vercel.app/downloads/ClipDeck-#{version}.dmg"
  name "ClipDeck"
  desc "Native, privacy-first clipboard manager for macOS"
  homepage "https://clipdeck-mac.vercel.app/"

  depends_on macos: :ventura

  # ClipDeck updates itself with Sparkle; `brew upgrade` is not needed.
  auto_updates true

  app "ClipDeck.app"

  # The app is not notarized yet: remove the download quarantine so the first
  # launch is not blocked by Gatekeeper.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ClipDeck.app"], must_succeed: false
  end

  uninstall quit: "com.clipdeck.app"

  zap trash: [
    "~/Library/Application Support/ClipboardManager",
    "~/Library/Preferences/com.clipdeck.app.plist",
  ]
end
