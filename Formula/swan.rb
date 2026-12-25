# Template for Formula/swan.rb in atpugvaraa/homebrew-atpugvaraa.
# The release workflow fills in 0.2.0, c646d27560dc48f0ba99738ad1b71f334f60f6847946dff5ffa3e816ac2ce156 and 455b12b815083b11ec7e1d935ae487bda3bcfd764c1bbadab88e75b451d2e361 and pushes it there.
class Swan < Formula
  desc "swift android: build, package and run Swift for Android"
  homepage "https://github.com/atpugvaraa/swan"
  version "0.2.0"
  license "MIT"

  on_macos do
    url "https://github.com/atpugvaraa/swan/releases/download/v0.2.0/swan-macos-universal.tar.gz"
    sha256 "c646d27560dc48f0ba99738ad1b71f334f60f6847946dff5ffa3e816ac2ce156"
  end

  on_linux do
    on_intel do
      url "https://github.com/atpugvaraa/swan/releases/download/v0.2.0/swan-linux-x86_64.tar.gz"
      sha256 "455b12b815083b11ec7e1d935ae487bda3bcfd764c1bbadab88e75b451d2e361"
    end
  end

  def install
    bin.install "swift-android"
  end

  def caveats
    <<~EOS
      Link it into your Swift toolchain so that `swift android` and `swift jvm` work:
        swift-android install
      That needs a swift.org toolchain (swiftly) and the Swift SDK for Android.
    EOS
  end

  test do
    assert_match "USAGE: swift android", shell_output("#{bin}/swift-android")
  end
end
