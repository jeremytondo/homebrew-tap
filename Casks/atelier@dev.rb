cask "atelier@dev" do
  version "0.3.0,20261206165437"
  sha256 "db51073b5568318e62fdaa77d947440491a4b134a10f79ed36d8a5882df42198"

  url "https://github.com/jeremytondo/atelier/releases/download/mac/dev/Atelier-#{version.csv.first}-#{version.csv.second}.zip"
  name "Atelier"
  desc "Keyboard-driven workspace: Desktops, numbered windows, Quick Apps, leader menu"
  homepage "https://github.com/jeremytondo/atelier/tree/main/mac"

  conflicts_with cask: "jeremytondo/tap/atelier"
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Atelier.app"
  binary "#{appdir}/Atelier.app/Contents/Helpers/atelier-mac"
  binary "#{appdir}/Atelier.app/Contents/Helpers/atelier"

  # On an upgrade Homebrew quits a running Atelier with this and opens the new
  # one afterwards; one that was closed stays closed. Atelier finishes a command
  # in progress before it goes.
  uninstall quit: "com.elevenideas.Atelier"

  # The configuration in ~/.config/atelier is yours and is never removed.
  zap trash: "~/Library/Application Support/Atelier"

  caveats <<~EOS
    This cask follows the newest development build; each one replaces the last.
    This cask installs Atelier.app along with the `atelier` and `atelier-mac` commands.
    Open Atelier once before using `atelier-mac`; until macOS confirms the
    app's first launch, the command waits.
    Your configuration and the window lists are kept through upgrades, channel
    changes, and uninstalling; `atelier-mac config open` opens the configuration.
    Run `atelier-mac doctor` after an upgrade. If Homebrew could not quit Atelier,
    it says the old build is still running, and `atelier-mac restart` puts that right.
  EOS
end
