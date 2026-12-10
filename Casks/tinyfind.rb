cask "tinyfind" do
  version "0.6.4"
  sha256 "a7a52462869c4abe30725fd610a6b9f64370e13a71813b5dece72f9c8e556dda"

  url "https://github.com/cktang88/tinyfind/releases/download/v#{version}/TinyFind.zip"
  name "TinyFind"
  desc "Find any file or app by name"
  homepage "https://github.com/cktang88/tinyfind"

  depends_on formula: "llama.cpp"
  depends_on macos: :sonoma

  app "TinyFind.app"

  # The old formula told people to symlink the app into /Applications.
  preflight_steps do
    remove "/Applications/TinyFind.app", symlink_target_contains: "/opt/tinyfind/"
  end

  uninstall quit: "local.tinyfind"

  zap trash: [
    "~/Library/Application Support/TinyFind",
    "~/Library/Preferences/local.tinyfind.plist",
  ]

  caveats <<~EOS
    TinyFind is not notarized by Apple. The first time you open it, macOS blocks it:
    open System Settings → Privacy & Security and click "Open Anyway".

    Turn off "Show Spotlight search" in System Settings → Keyboard → Keyboard Shortcuts → Spotlight,
    then press ⌘Space to open TinyFind.
  EOS
end
