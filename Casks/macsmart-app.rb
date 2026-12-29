# typed: strict
# frozen_string_literal: true

cask "macsmart-app" do
  version "1.8.0"
  sha256 "7e9ee6f19588484753fc1db6d9e83c0af72a406f65ff977f707aa79d15adc14a"

  url "https://github.com/Freddicus/mac-usb-smart/releases/download/v#{version}/macsmart-app-#{version}.zip"
  name "macsmart"
  desc "Check drives, flash drives and memory cards, and rescue files from them"
  homepage "https://github.com/Freddicus/mac-usb-smart"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "macsmart.app"

  # Turns the app's root helper off, and its entry in Login Items & Extensions with it.
  uninstall quit:   "com.freddicusgames.macsmart.app",
            script: {
              executable:   "#{appdir}/macsmart.app/Contents/MacOS/macsmartApp",
              args:         ["--remove-helper"],
              must_succeed: false,
            }

  # Not the saved reports: they are the history of your drives.
  zap trash: [
    "~/Library/Preferences/com.freddicusgames.macsmart.app.plist",
    "~/Library/Saved Application State/com.freddicusgames.macsmart.app.savedState",
  ]

  caveats <<~EOS
    At the first read, macOS asks you to turn on the app's helper in System Settings,
    and then whether it may use files on a removable volume.

    For drive-specific attribute names (optional):
      brew install smartmontools
  EOS
end
