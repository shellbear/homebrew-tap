class Labelkit < Formula
  desc "Bounding-box annotator for Apple Create ML object-detection datasets"
  homepage "https://github.com/shellbear/labelkit"
  version "0.3.0"
  license "MIT"

  depends_on macos: :sonoma

  on_arm do
    url "https://github.com/shellbear/labelkit/releases/download/v0.3.0/labelkit-v0.3.0-arm64.tar.gz"
    sha256 "bc2c26a5aa5a3f62e689d034ccece33c9d83e262099f4d5e0b4cffcace5219e6"
  end

  on_intel do
    url "https://github.com/shellbear/labelkit/releases/download/v0.3.0/labelkit-v0.3.0-x86_64.tar.gz"
    sha256 "731f99c17a13a15279911e1017285eb40ca8384dab92adc3d14a6041baea5d0f"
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
