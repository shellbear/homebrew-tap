class Labelkit < Formula
  desc "Bounding-box annotator for Apple Create ML object-detection datasets"
  homepage "https://github.com/shellbear/labelkit"
  url "https://github.com/shellbear/labelkit/releases/download/v0.1.0/labelkit-v0.1.0-macos.tar.gz"
  sha256 "26fbe980d0d247ee42930af4296eac0fdb28bdf5c58241b3bca667883f1402cc"
  license "MIT"
  version "0.1.0"

  depends_on macos: :sonoma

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
