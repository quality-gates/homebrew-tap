class Mutago < Formula
  desc "Mutation testing for Go"
  homepage "https://github.com/quality-gates/mutago"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/quality-gates/mutago/releases/download/v2.10.48/mutago_2.10.48_darwin_arm64.tar.gz?version=2.10.48"
      sha256 "c7ca4ee1bf1c6c3768642edb3b40c00e06592870de3129d6e351c4f65bf192d8"
    end

    on_intel do
      url "https://github.com/quality-gates/mutago/releases/download/v2.10.48/mutago_2.10.48_darwin_amd64.tar.gz?version=2.10.48"
      sha256 "331f85ec4ca3c72ea85caf1b45dba2cff4e679a97b26ddda38ca26c2dddefa44"
    end
  end

  def install
    bin.install "mutago"
    prefix.install "LICENSE"
  end

  test do
    assert_match "2.10.48", shell_output("#{bin}/mutago --version")
  end
end
