class Labelkit < Formula
  desc "Bounding-box annotator for Apple Create ML object-detection datasets"
  homepage "https://github.com/shellbear/labelkit"
  version "0.3.1"
  license "MIT"

  depends_on macos: :sonoma

  on_arm do
    url "https://github.com/shellbear/labelkit/releases/download/v0.3.1/labelkit-v0.3.1-arm64.tar.gz"
    sha256 "1da3f812c480aa287a99c95f461e68630dac8753e5da251ebaee19e10b1b7c79"
  end

  on_intel do
    url "https://github.com/shellbear/labelkit/releases/download/v0.3.1/labelkit-v0.3.1-x86_64.tar.gz"
    sha256 "8f7066c0e58dadb01a8ccc9eb7f3a597e586bf0d9e630bbefe3091d9663f826b"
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
