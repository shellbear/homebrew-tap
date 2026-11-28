class Labelkit < Formula
  desc "Bounding-box annotator for Apple Create ML object-detection datasets"
  homepage "https://github.com/shellbear/labelkit"
  version "0.2.1"
  license "MIT"

  depends_on macos: :sonoma

  on_arm do
    url "https://github.com/shellbear/labelkit/releases/download/v0.2.1/labelkit-v0.2.1-arm64.tar.gz"
    sha256 "b7b4036b36e90122b3afa190ae499c58cceedd00f0004a4a34c776bb9a51cb0c"
  end

  on_intel do
    url "https://github.com/shellbear/labelkit/releases/download/v0.2.1/labelkit-v0.2.1-x86_64.tar.gz"
    sha256 "091e1316f706186a2d08b8f3b2e88760504d14ccddd3b720f2cdc2ca1f6dd1b2"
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
