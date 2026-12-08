# Formula for zitrocy/homebrew-tap.
# scripts/release.sh substitutes the version and the sha256 values from the
# release checksums, then copies the result to zitrocy/homebrew-tap when that
# repository exists and this token can push. A missing tap is a warning, not a
# failed release.
class Gcrun < Formula
  desc "Terminal UI and CLI for Google Cloud Run"
  homepage "https://github.com/zitrocy/gcrun"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zitrocy/gcrun/releases/download/v0.4.1/gcrun-darwin-arm64"
      sha256 "72dafb46ad849d2ae95fdeb6784a70f0fc3037e153e5df215a59b793112574e9"
    end
    on_intel do
      url "https://github.com/zitrocy/gcrun/releases/download/v0.4.1/gcrun-darwin-amd64"
      sha256 "f66775214ec23e8baf8fee974b153d435b19fa1404cb378598529a874c22e326"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zitrocy/gcrun/releases/download/v0.4.1/gcrun-linux-amd64"
      sha256 "9ec716787d71afa07587dce61bb10772238730fe405cb95964b7d7a7f35aeb36"
    end
    on_arm do
      url "https://github.com/zitrocy/gcrun/releases/download/v0.4.1/gcrun-linux-arm64"
      sha256 "4af177a16c4fda91d47c393ed903c3c0726aa71a8b7fab1e79bd9f6aba9c468a"
    end
  end

  def install
    bin.install Dir["gcrun-*"].first => "gcrun"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/gcrun --version")
  end
end
