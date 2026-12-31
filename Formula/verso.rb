class Verso < Formula
  desc "Run AI tools on your Verso Station from the terminal"
  homepage "https://github.com/GESS32/verso"
  url "https://github.com/GESS32/verso/releases/download/station-v0.1.1/verso-0.1.1-macos.tar.gz"
  sha256 "dd70665805b32a22d8c2a9f4fdd606a4ecd07b64cfbd845aa92903f5a6cdf557"
  license "MPL-2.0"

  depends_on macos: :ventura

  # The binary of the release, for both kinds of Mac: a build would need Rust, CMake and several minutes
  def install
    bin.install "verso"
    doc.install "third-party-licenses.txt"
  end

  test do
    assert_equal "verso #{version}", shell_output("#{bin}/verso --version").chomp
    ENV["VERSO_CONFIG"] = testpath/"config.json"
    system bin/"verso", "profile", "add", "test", "--url", "http://127.0.0.1:1"
    assert_match "http://127.0.0.1:1", shell_output("#{bin}/verso profile list")
  end
end
