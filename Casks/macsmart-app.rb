# typed: strict
# frozen_string_literal: true

cask "macsmart-app" do
  version "1.3.0"
  sha256 "46b10d2a7ed84a03b81a2df81187ad5e1d7988f0437b27ad58b0d50cc5f6e2fe"

  url "https://github.com/Freddicus/mac-usb-smart/releases/download/v#{version}/macsmart-app-#{version}.zip"
  name "macsmart"
  desc "Read SMART health data from SATA drives in USB adapters"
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
