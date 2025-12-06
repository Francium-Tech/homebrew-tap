class Scanify < Formula
  desc "Transform PDF documents to look like scanned documents"
  homepage "https://github.com/Francium-Tech/scanify"
  url "https://github.com/Francium-Tech/scanify/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "d5558cd419c8d46bdc958064cb97f963d1ea793866414c025906ec15033512ed"
  license "MIT"

  depends_on xcode: ["14.0", :build]
  depends_on :macos

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox"
    bin.install ".build/release/scanify"
  end

  test do
    assert_match "1.0.0", shell_output("#{bin}/scanify --version")
  end
end
