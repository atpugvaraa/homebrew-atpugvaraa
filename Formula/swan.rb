# Template for Formula/swan.rb in atpugvaraa/homebrew-atpugvaraa.
# The release workflow fills in 0.3.0, ce655830401ca7b5927a637cdc1321b4cd01d3ba595f74ffb42dea5dbb4017af and 491f3d188285cb37369056d60ef2473e71bc6d2d0aa84be30536fc1126ed8e19 and pushes it there.
class Swan < Formula
  desc "swift android: build, package and run Swift for Android"
  homepage "https://github.com/atpugvaraa/swan"
  version "0.3.0"
  license "MIT"

  on_macos do
    url "https://github.com/atpugvaraa/swan/releases/download/v0.3.0/swan-macos-universal.tar.gz"
    sha256 "ce655830401ca7b5927a637cdc1321b4cd01d3ba595f74ffb42dea5dbb4017af"
  end

  on_linux do
    on_intel do
      url "https://github.com/atpugvaraa/swan/releases/download/v0.3.0/swan-linux-x86_64.tar.gz"
      sha256 "491f3d188285cb37369056d60ef2473e71bc6d2d0aa84be30536fc1126ed8e19"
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
