cask "cachalot" do
  version "0.2.0"
  sha256 "8f407f957cecf235e5444598b4869ae37e69807e898567b5fde41bcd689215f7"

  url "https://github.com/chdominguez/cachalot/releases/download/v#{version}/Cachalot-#{version}.zip"
  name "Cachalot"
  desc "Talk to your Orca agents from the menu bar"
  homepage "https://github.com/chdominguez/cachalot"

  depends_on macos: ">= :tahoe"
  depends_on arch: :arm64

  app "Cachalot.app"

  uninstall quit: "com.chdominguez.Cachalot"

  zap trash: [
    "~/Library/Logs/Cachalot.log",
    "~/Library/Preferences/com.chdominguez.Cachalot.plist",
  ]

  caveats <<~EOS
    Cachalot is not notarized yet. If macOS says it can't verify the app, run:
      xattr -dr com.apple.quarantine /Applications/Cachalot.app
  EOS
end
