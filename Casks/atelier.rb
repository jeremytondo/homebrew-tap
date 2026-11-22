cask "atelier" do
  version "0.0.2,20261122024344"
  sha256 "52954cc8b558ed09f8e1e9370df7736c9d0f0db89bc99c06f107f79431602a66"

  url "https://github.com/jeremytondo/atelier-next/releases/download/v#{version.csv.first}/Atelier-#{version.csv.first}-#{version.csv.second}.zip"
  name "Atelier"
  desc "Keyboard-driven workspace: Desktops, numbered windows, Quick Apps, leader menu"
  homepage "https://github.com/jeremytondo/atelier-next"

  conflicts_with cask: "jeremytondo/tap/atelier@dev"
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Atelier.app"
  binary "#{appdir}/Atelier.app/Contents/Helpers/atelier-mac"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Atelier.app/Contents/Helpers/atelier-mac"]
  end

  # On an upgrade Homebrew quits a running Atelier with this and opens the new
  # one afterwards; one that was closed stays closed. Atelier finishes a command
  # in progress before it goes.
  uninstall quit: "com.elevenideas.Atelier"

  # The configuration in ~/.config/atelier is yours and is never removed.
  zap trash: "~/Library/Application Support/Atelier"

  caveats <<~EOS
    Stable releases keep their versioned downloads.
    Your configuration and the window lists are kept through upgrades, channel
    changes, and uninstalling; `atelier-mac config open` opens the configuration.
    Run `atelier-mac doctor` after an upgrade. If Homebrew could not quit Atelier,
    it says the old build is still running, and `atelier-mac restart` puts that right.
  EOS
end
