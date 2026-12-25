class Mutago < Formula
  desc "Mutation testing for Go"
  homepage "https://github.com/quality-gates/mutago"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/quality-gates/mutago/releases/download/v2.10.47/mutago_2.10.47_darwin_arm64.tar.gz?version=2.10.47"
      sha256 "6a4d17ce46601db37a99aba4ff3b33f2276f1cfdf6bb99a97e7638b47eb9ae0a"
    end

    on_intel do
      url "https://github.com/quality-gates/mutago/releases/download/v2.10.47/mutago_2.10.47_darwin_amd64.tar.gz?version=2.10.47"
      sha256 "c744cac9d737c7763b7d7bec9fcbadb587c3469beab61d4ad717a10e6fcff3b6"
    end
  end

  def install
    bin.install "mutago"
    prefix.install "LICENSE"
  end

  test do
    assert_match "2.10.47", shell_output("#{bin}/mutago --version")
  end
end
