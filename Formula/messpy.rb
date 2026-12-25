class Messpy < Formula
  desc "Mess detector for Python"
  homepage "https://github.com/quality-gates/messpy"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/quality-gates/messpy/releases/download/v0.1.25/messpy_0.1.25_darwin_arm64.tar.gz?version=0.1.25"
      sha256 "9346c0cbf04fdf23437a496cf5b0c1a363d098bcb7bfd9fd6059cd6ed50d8d4f"
    end

    on_intel do
      url "https://github.com/quality-gates/messpy/releases/download/v0.1.25/messpy_0.1.25_darwin_amd64.tar.gz?version=0.1.25"
      sha256 "1bb71ccead8ce9b13462f104ba49fc7280d8e8b0055700f2442b861bf58a17ab"
    end
  end

  def install
    bin.install "messpy"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.25", shell_output("#{bin}/messpy --version")
  end
end
