class Mutaswift < Formula
  desc "Mutation testing for Swift"
  homepage "https://github.com/quality-gates/mutaswift"
  url "https://github.com/quality-gates/mutaswift/releases/download/v0.2.0/mutaswift-0.2.0.tar.gz"
  sha256 "fda90afec55f1020fd67b9db2a05b5889031ef16c5b40366632433cf7fa2d816"
  license "MIT"

  depends_on xcode: ["16.0", :build]
  depends_on macos: :sonoma

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/mutaswift"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mutaswift --version")
    (testpath/"Package.swift").write "// swift-tools-version: 6.0"
    (testpath/"Sources/Flag.swift").write "func enabled() -> Bool { true }"
    assert_match "boolean", shell_output("#{bin}/mutaswift --dry-run")
  end
end
