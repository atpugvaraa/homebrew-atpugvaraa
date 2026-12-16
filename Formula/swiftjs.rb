class Swiftjs < Formula
  desc "SwiftUI on Web Toolchain"
  homepage "https://github.com/atpugvaraa/swift.js"
  url "https://github.com/atpugvaraa/swift.js/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "7af7355742277ecead943d35624ecd847a575a06e41e406375e16e31fd77b420"
  license "MIT"

  depends_on xcode: ["16.0", :build]
  depends_on "atpugvaraa/atpugvaraa/create-swiftjs-app"
  depends_on "oven-sh/bun/bun"

  # Explicitly depend on the scaffolder from this same tap

  def install
    system "swift", "build", "--disable-sandbox", "--configuration", "release"
    bin.install Dir[".build/**/release/swiftjs"].first
  end

  test do
    # Basic smoke test to ensure the binary executes
    system "#{bin}/swiftjs", "--help"
  end
end
