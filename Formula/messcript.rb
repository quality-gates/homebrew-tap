class Messcript < Formula
  desc "Mess detector for JavaScript and TypeScript"
  homepage "https://github.com/quality-gates/messcript"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/quality-gates/messcript/releases/download/v0.1.23/messcript_0.1.23_darwin_arm64.tar.gz?version=0.1.23"
      sha256 "188962b87aa0fb81f326cdbb8b2be9252475630a343ca8a71e48d2c64d25f098"
    end

    on_intel do
      url "https://github.com/quality-gates/messcript/releases/download/v0.1.23/messcript_0.1.23_darwin_amd64.tar.gz?version=0.1.23"
      sha256 "75d2b109e2a43a089260d77e6c06417cb45791998f7d5932d3720d90cedc85c5"
    end
  end

  def install
    bin.install "messcript"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.23", shell_output("#{bin}/messcript --version")
  end
end
