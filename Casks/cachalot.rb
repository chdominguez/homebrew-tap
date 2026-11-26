cask "cachalot" do
  version "0.1.0"
  sha256 "6fa38600316d7f66262e09c1609ad717d173392199ac35669a4c65595fc37672"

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
    Cachalot is not notarized yet. If macOS refuses to open it, right-click it in
    Applications and choose Open, or reinstall with --no-quarantine.
  EOS
end
