class Tinyfind < Formula
  desc "Find any file or app on your Mac by name"
  homepage "https://github.com/cktang88/tinyfind"
  url "https://github.com/cktang88/tinyfind/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "cb2d5ff335ac9703b464987beecb7b222ee7cf937baf8da74347beec938188eb"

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
      Put TinyFind in Applications, then open it and press ⌥Space:
        ln -sf #{opt_prefix}/TinyFind.app /Applications/TinyFind.app
        open /Applications/TinyFind.app
    EOS
  end

  test do
    assert_predicate prefix/"TinyFind.app/Contents/MacOS/TinyFind", :executable?
  end
end
