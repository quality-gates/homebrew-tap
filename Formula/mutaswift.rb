class Mutaswift < Formula
  desc "Mutation testing for Swift"
  homepage "https://github.com/quality-gates/mutaswift"
  url "https://github.com/quality-gates/mutaswift/releases/download/v0.1.1/mutaswift-0.1.1.tar.gz"
  sha256 "8e01f26b9dfd6b5181b78289978ba3cbfdd56cf472208244e1799ef8f8db2084"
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
