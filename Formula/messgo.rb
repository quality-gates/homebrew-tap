class Messgo < Formula
  desc "PHP Mess Detector port for Go"
  homepage "https://github.com/quality-gates/messgo"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/quality-gates/messgo/releases/download/v0.5.16/messgo_0.5.16_darwin_arm64.tar.gz?version=0.5.16"
      sha256 "f892ea6c0e47a6297c4963e8c2bb54c1c3692aeb5d2c6d6fa911d7b88188c4b0"
    end

    on_intel do
      url "https://github.com/quality-gates/messgo/releases/download/v0.5.16/messgo_0.5.16_darwin_amd64.tar.gz?version=0.5.16"
      sha256 "be0009c98755bbad877cc41e0fba52eb4f95b8ab2219f5f4b9cb3e2bb32e0086"
    end
  end

  def install
    bin.install "messgo"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.5.16", shell_output("#{bin}/messgo --version")
  end
end
