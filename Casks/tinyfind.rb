cask "tinyfind" do
  version "0.6.6"
  sha256 "e7e056ed7ac837fa0cf46e9474ae40bae052a0326ae3d4ef81c2abf10c3dc0a5"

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
