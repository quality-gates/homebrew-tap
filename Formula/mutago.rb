class Mutago < Formula
  desc "Mutation testing for Go"
  homepage "https://github.com/quality-gates/mutago"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/quality-gates/mutago/releases/download/v2.10.49/mutago_2.10.49_darwin_arm64.tar.gz?version=2.10.49"
      sha256 "9a09e3928c59651325515e29d022223a30c11f41c884e03e105941cc7b0c9aac"
    end

    on_intel do
      url "https://github.com/quality-gates/mutago/releases/download/v2.10.49/mutago_2.10.49_darwin_amd64.tar.gz?version=2.10.49"
      sha256 "46ebf12ec57022231e570454455359e9081abeaa1a0d38f29ed1bed36cf9bbca"
    end
  end

  def install
    bin.install "mutago"
    prefix.install "LICENSE"
  end

  test do
    assert_match "2.10.49", shell_output("#{bin}/mutago --version")
  end
end
