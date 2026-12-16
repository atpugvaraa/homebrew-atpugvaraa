class CreateSwiftjsApp < Formula
  desc "Scaffolding tool for swift.js applications"
  homepage "https://github.com/atpugvaraa/create-swiftjs-app"
  url "https://github.com/atpugvaraa/create-swiftjs-app/archive/refs/tags/v0.0.3.tar.gz"
  sha256 "f84d019b3d9f467a0fe8f675fb48f58e6389a29197718ae3f1f1f7ff27d6a573"
  license "MIT"

  depends_on "go" => :build

  def install
    # Uses standard Homebrew Go arguments to build the binary and place it in 'bin'
    system "go", "build", *std_go_args(output: bin/"create-swiftjs-app"), "."
  end

  test do
    # Verifies the tool runs and prints usage information
    assert_match "Usage:", shell_output("#{bin}/create-swiftjs-app --help")
  end
end
