class Scanify < Formula
  desc "Transform PDF documents to look like scanned documents"
  homepage "https://github.com/Francium-Tech/scanify"
  url "https://github.com/Francium-Tech/scanify/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "f21ccecfe161bbb380fb982c8fe2d69d5521dda3b7ed6139af285782012a36e1"
  license "MIT"

  depends_on :macos => :monterey

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox"
    bin.install ".build/release/scanify"
  end

  test do
    assert_match "1.0.0", shell_output("#{bin}/scanify --version")
  end
end
