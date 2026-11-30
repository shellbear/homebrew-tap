class Castor < Formula
  desc "Stream any video from your Mac to Apple TV and Chromecast"
  homepage "https://github.com/shellbear/castor"
  version "0.2.1"
  license "MIT"

  depends_on macos: :sonoma

  on_arm do
    url "https://github.com/shellbear/castor/releases/download/v0.2.1/castor-v0.2.1-arm64.tar.gz"
    sha256 "2dcd9e826634f16e55407dedc52a22aadc2c3fe9f52420dd8f47ada0e9622944"
  end

  on_intel do
    url "https://github.com/shellbear/castor/releases/download/v0.2.1/castor-v0.2.1-x86_64.tar.gz"
    sha256 "f65e2b64f8120d58fefa5d20e5595813b48c9b44fe8a2140aeed115f688d337a"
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
