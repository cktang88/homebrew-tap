class Tinyfind < Formula
  desc "Find any file or app on your Mac by name"
  homepage "https://github.com/cktang88/tinyfind"
  url "https://github.com/cktang88/tinyfind/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "a4fe4f51fdf794d636f4d7127b524f1cc9e91f64abd4cd6cb1bcdcf03d9dc680"

  depends_on macos: :sonoma
  uses_from_macos "swift" => :build

  def install
    system "swift", "build", *std_swift_args, "--product", "TinyFind"
    contents = prefix/"TinyFind.app/Contents"
    (contents/"MacOS").install ".build/release/TinyFind"
    contents.install "Resources/Info.plist"
    system "codesign", "--force", "--sign", "-", prefix/"TinyFind.app"
  end

  def caveats
    <<~EOS
      Turn off "Show Spotlight search" in System Settings → Keyboard → Keyboard Shortcuts → Spotlight.
      Run these commands, then press ⌘Space to open TinyFind.
        ln -sf #{opt_prefix}/TinyFind.app /Applications/TinyFind.app
        open /Applications/TinyFind.app
    EOS
  end

  test do
    assert_predicate prefix/"TinyFind.app/Contents/MacOS/TinyFind", :executable?
  end
end
