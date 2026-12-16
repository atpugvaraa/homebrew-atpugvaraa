# Template for Formula/swan.rb in atpugvaraa/homebrew-atpugvaraa.
# The release workflow fills in 0.1.1, 5b55d9b66f2398dcf497e496a53eb776a70a65daa3c310a3407f957629fd9170 and 27f631b61a88c479c23dc4f6939b03a0b91032a61847044523969b2a7b718ce4 and pushes it there.
class Swan < Formula
  desc "swift android: build, package and run Swift for Android"
  homepage "https://github.com/atpugvaraa/swan"
  version "0.1.1"
  license "MIT"

  on_macos do
    url "https://github.com/atpugvaraa/swan/releases/download/v0.1.1/swan-macos-universal.tar.gz"
    sha256 "5b55d9b66f2398dcf497e496a53eb776a70a65daa3c310a3407f957629fd9170"
  end

  on_linux do
    on_intel do
      url "https://github.com/atpugvaraa/swan/releases/download/v0.1.1/swan-linux-x86_64.tar.gz"
      sha256 "27f631b61a88c479c23dc4f6939b03a0b91032a61847044523969b2a7b718ce4"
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
