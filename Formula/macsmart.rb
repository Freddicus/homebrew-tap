class Macsmart < Formula
  desc "Read SMART health data from SATA drives in USB adapters"
  homepage "https://github.com/Freddicus/mac-usb-smart"
  url "https://github.com/Freddicus/mac-usb-smart/releases/download/v1.1.0/macsmart-1.1.0-macos-universal.zip"
  sha256 "ef21ffd41b6aaa2e74c2cc16237938ab6491f7d38d340a5e3b3db370ffe83e0b"
  license "MIT"

  depends_on macos: :sequoia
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
