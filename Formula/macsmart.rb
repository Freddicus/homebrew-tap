class Macsmart < Formula
  desc "Check drives, flash drives and memory cards, and rescue files from them"
  homepage "https://github.com/Freddicus/mac-usb-smart"
  url "https://github.com/Freddicus/mac-usb-smart/releases/download/v1.7.0/macsmart-1.7.0-macos-universal.zip"
  sha256 "c2cb4225c9ecab854260b295b548eee836a61d247c90fa78cc3b205ea2973c28"
  license "MIT"

  depends_on macos: :monterey
  # Only for drive-specific attribute names; everything works without it.
  depends_on "smartmontools" => :recommended

  def install
    # The release binary, signed and notarized by Freddicus Game Studios, LLC.
    bin.install "macsmart"
  end

  def caveats
    <<~EOS
      Reading a drive needs root, and unmounts its volumes for a few seconds:
        macsmart list
        sudo macsmart read
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/macsmart --version")
    assert_match "no USB device matches", shell_output("#{bin}/macsmart read NO-SUCH-SERIAL 2>&1", 1)
  end
end
