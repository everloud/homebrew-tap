# The command-line tool, built, signed and notarized by the release of
# everloud/revid. Its release job updates `version` and `sha256` here.
class Revid < Formula
  desc "Say how a video was made: shots, transitions, on-screen text and sound"
  homepage "https://download.everloud.ai/revid/install.sh"
  url "https://download.everloud.ai/revid/cli/0.3.0/revid-0.3.0-aarch64-apple-darwin.tar.gz"
  sha256 "61509e532640d606a7c87ab30a37b4f3ca5130dd94357c68aa62056d790a66a1"
  license :cannot_represent

  livecheck do
    url "https://download.everloud.ai/revid/cli/latest.txt"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on arch: :arm64
  # revid takes ffmpeg and ffprobe from PATH when it finds them, instead of
  # downloading a static build on first use.
  depends_on "ffmpeg"
  depends_on :macos

  def install
    # revid runs revid-agent from its own folder.
    bin.install "revid", "revid-agent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revid --version")
    system bin/"revid-agent", "catalog"
  end
end
