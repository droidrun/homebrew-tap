class MobilerunIos < Formula
  desc "Bridge a local iPhone to the Mobilerun cloud over a single websocket"
  homepage "https://github.com/droidrun/mobilerun-ios-releases"
  version "0.8.0"

  # Portal recording and the browser-compat H.264 transcoder spawn ffmpeg; the
  # release is validated against FFmpeg 8. ffmpeg@8 is keg-only, and the binary
  # looks for it under `opt/ffmpeg@8` when `ffmpeg` is not on PATH.
  depends_on "ffmpeg@8"

  on_macos do
    on_arm do
      url "https://github.com/droidrun/mobilerun-ios-releases/releases/download/v0.8.0/mobilerun-ios-v0.8.0-darwin-arm64"
      sha256 "70ac73b1782cea2c65ec5e17ca21aa2db9e25541b117529a0f6075904855bdf9"
    end
    on_intel do
      url "https://github.com/droidrun/mobilerun-ios-releases/releases/download/v0.8.0/mobilerun-ios-v0.8.0-darwin-amd64"
      sha256 "973e15f003b0e4623535be6b348aae92a1e5d6d538d4217668588265e074e914"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/droidrun/mobilerun-ios-releases/releases/download/v0.8.0/mobilerun-ios-v0.8.0-linux-arm64"
      sha256 "4bf8c631ea714117a43c9b19f2f95fe29633119b08e8cb61fae2c1323ab62f66"
    end
    on_intel do
      url "https://github.com/droidrun/mobilerun-ios-releases/releases/download/v0.8.0/mobilerun-ios-v0.8.0-linux-amd64"
      sha256 "358d470d5a2f649ff683fd0ee923511867c4ab03767ad3a31bec71186900abda"
    end
  end

  def install
    binary = Dir["mobilerun-ios-v*"].first
    odie "no mobilerun-ios binary found in staging dir" if binary.nil?
    bin.install binary => "mobilerun-ios"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mobilerun-ios --version")
  end
end
