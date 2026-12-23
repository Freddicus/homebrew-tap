class Macsmart < Formula
  desc "Read SMART health data from SATA drives in USB adapters"
  homepage "https://github.com/Freddicus/mac-usb-smart"
  url "https://github.com/Freddicus/mac-usb-smart/releases/download/v1.4.0/macsmart-1.4.0-macos-universal.zip"
  sha256 "558b0f5db103da751f1ae664e14f54372e7236f604ed0b54a543e7de6b73518a"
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
