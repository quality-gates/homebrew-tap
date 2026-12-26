class Mutaswift < Formula
  desc "Mutation testing for Swift"
  homepage "https://github.com/quality-gates/mutaswift"
  url "https://github.com/quality-gates/mutaswift/releases/download/v0.1.2/mutaswift-0.1.2.tar.gz"
  sha256 "7c4fa9d802d6b32d967bc8928e29859db3331ba4119fd05922a6c79450edb509"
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
