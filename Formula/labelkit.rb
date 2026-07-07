class Labelkit < Formula
  desc "Bounding-box annotator for Apple Create ML object-detection datasets"
  homepage "https://github.com/shellbear/labelkit"
  version "0.1.1"
  license "MIT"

  depends_on macos: :sonoma

  on_arm do
    url "https://github.com/shellbear/labelkit/releases/download/v0.1.1/labelkit-v0.1.1-arm64.tar.gz"
    sha256 "cd20686eed0cf67f91e88414f2b33e830c2ad1bc0cee1cd70b3b7843edbb2355"
  end

  on_intel do
    url "https://github.com/shellbear/labelkit/releases/download/v0.1.1/labelkit-v0.1.1-x86_64.tar.gz"
    sha256 "d56ba87c9737f6ec6007f18587208e336b660742eb39ef30f378b950c18bf762"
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
