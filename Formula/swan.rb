# Template for Formula/swan.rb in atpugvaraa/homebrew-atpugvaraa.
# The release workflow fills in 0.1.0, 962995b22a615a2106f545da917cee1852e56998367fd36f33c1df53da9c8716 and 358c143509e109b1e0f311e7ed5cfad9b2460aec7f26d87a4b6ab1d692194990 and pushes it there.
class Swan < Formula
  desc "swift android: build, package and run Swift for Android"
  homepage "https://github.com/atpugvaraa/swan"
  version "0.1.0"
  license "MIT"

  on_macos do
    url "https://github.com/atpugvaraa/swan/releases/download/v0.1.0/swan-macos-universal.tar.gz"
    sha256 "962995b22a615a2106f545da917cee1852e56998367fd36f33c1df53da9c8716"
  end

  on_linux do
    on_intel do
      url "https://github.com/atpugvaraa/swan/releases/download/v0.1.0/swan-linux-x86_64.tar.gz"
      sha256 "358c143509e109b1e0f311e7ed5cfad9b2460aec7f26d87a4b6ab1d692194990"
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
