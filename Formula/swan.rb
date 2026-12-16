# Template for Formula/swan.rb in atpugvaraa/homebrew-atpugvaraa.
# The release workflow fills in 0.1.2, 7682a281849212912c179ec051a42a4c0a8f80fa2cc1e9af31721b294aac8a4c and a9e8cc272efdbfb9c5fe0ef5ef4454db51ae5eff82ce0b6fc258f7ccd55acee6 and pushes it there.
class Swan < Formula
  desc "swift android: build, package and run Swift for Android"
  homepage "https://github.com/atpugvaraa/swan"
  version "0.1.2"
  license "MIT"

  on_macos do
    url "https://github.com/atpugvaraa/swan/releases/download/v0.1.2/swan-macos-universal.tar.gz"
    sha256 "7682a281849212912c179ec051a42a4c0a8f80fa2cc1e9af31721b294aac8a4c"
  end

  on_linux do
    on_intel do
      url "https://github.com/atpugvaraa/swan/releases/download/v0.1.2/swan-linux-x86_64.tar.gz"
      sha256 "a9e8cc272efdbfb9c5fe0ef5ef4454db51ae5eff82ce0b6fc258f7ccd55acee6"
    end
  end

  def install
    bin.install "swift-android"
  end

  def caveats
    <<~EOS
      Link it into your Swift toolchain so that `swift android` works:
        swift-android install
      That needs a swift.org toolchain (swiftly) and the Swift SDK for Android.
    EOS
  end

  test do
    assert_match "USAGE: swift android", shell_output("#{bin}/swift-android")
  end
end
