class Labelkit < Formula
  desc "Bounding-box annotator for Apple Create ML object-detection datasets"
  homepage "https://github.com/shellbear/labelkit"
  version "0.2.0"
  license "MIT"

  depends_on macos: :sonoma

  on_arm do
    url "https://github.com/shellbear/labelkit/releases/download/v0.2.0/labelkit-v0.2.0-arm64.tar.gz"
    sha256 "47c5da4ccc30c451059e600babcf2dc0456086fb5b1c801edfbaee903be9ebd5"
  end

  on_intel do
    url "https://github.com/shellbear/labelkit/releases/download/v0.2.0/labelkit-v0.2.0-x86_64.tar.gz"
    sha256 "e16191b9d5fe43a18b13841a4c3a57fce732664eb21cc27149eeaabf2357d0ca"
  end

  def install
    bin.install "labelkit"
    # The CLI shim relaunches through the bundle (LaunchServices activation);
    # it looks for labelkit.app next to the binary or in the keg root.
    prefix.install "labelkit.app"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/labelkit --version")
  end
end
