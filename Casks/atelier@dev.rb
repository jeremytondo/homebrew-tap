cask "atelier@dev" do
  version "0.3.0,20261207040724"
  sha256 "a80549c4abc2f12675453d347d19acaa991ebfe351ddc1a6d009c906cd058640"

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

  # On an upgrade or an uninstall Homebrew takes the app's server out of
  # launchd, then quits a running Atelier, which finishes a command in progress
  # first; on an upgrade it opens the new one afterwards, which loads the new
  # server. See "On a Mac with Atelier.app" in docs/operations.md.
  uninstall launchctl: "dev.atelier.server",
            quit:      "com.elevenideas.Atelier"

  # The configuration in ~/.config/atelier is yours and is never removed.
  zap trash: "~/Library/Application Support/Atelier"

  caveats <<~EOS
    This cask follows the newest development build; each one replaces the last.
    This cask installs Atelier.app along with the `atelier` and `atelier-mac` commands.
    Open Atelier once before using `atelier-mac`; until macOS confirms the
    app's first launch, the command waits.
    Atelier runs the Atelier server from inside the app, now and at every
    login. To reach it from your other machines, run `atelier server install`
    once, which only points Tailscale Serve at it.
    Your configuration and the window lists are kept through upgrades, channel
    changes, and uninstalling; `atelier-mac config open` opens the configuration.
    Run `atelier-mac doctor` after an upgrade. If Homebrew could not quit Atelier,
    it says the old build is still running, and `atelier-mac restart` puts that right.
  EOS
end
