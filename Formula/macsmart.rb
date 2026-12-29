class Macsmart < Formula
  desc "Check drives, flash drives and memory cards, and rescue files from them"
  homepage "https://github.com/Freddicus/mac-usb-smart"
  url "https://github.com/Freddicus/mac-usb-smart/releases/download/v1.8.0/macsmart-1.8.0-macos-universal.zip"
  sha256 "af819426c8b9892b9017b268e7ed0a214963a42946aa8f90a14ed7ebdb189c8d"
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
