class Castor < Formula
  desc "Stream any video from your Mac to Apple TV, Chromecast and Smart TVs"
  homepage "https://github.com/shellbear/castor"
  version "0.2.0"
  license "MIT"

  depends_on macos: :sonoma

  on_arm do
    url "https://github.com/shellbear/castor/releases/download/v0.2.0/castor-v0.2.0-arm64.tar.gz"
    sha256 "68d325c1bd4f173e94078a227b2b5855e24ca385a8d92ef25191e893a2b0908b"
  end

  on_intel do
    url "https://github.com/shellbear/castor/releases/download/v0.2.0/castor-v0.2.0-x86_64.tar.gz"
    sha256 "896cae1a225dc5bd9cfedb1258a8d37c2ec323155f43027aec8894c04b8eb0b6"
  end

  def install
    bin.install "castor"
    # Castor is a menu bar app. The `castor` launcher opens the bundle and
    # forwards commands to it; it looks for Castor.app in the keg root.
    # The bundle carries its own LGPL ffmpeg, so nothing else is needed.
    prefix.install "Castor.app"
  end

  def caveats
    <<~EOS
      Castor lives in the menu bar. Start it with:
        castor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/castor --version")
  end
end
