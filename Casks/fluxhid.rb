# FluxHID Homebrew Cask — template.
#
# Lives in the tap repo MelikhanKundakci/homebrew-tap as Casks/fluxhid.rb
# (tap name: melikhankundakci/tap). scripts/homebrew/update-cask.sh fills in
# 1.0.8 and 1d2aac52a442ca35a94d8a54f0d66fb0250f09318b36a58fc987fcd92d47540e from a published GitHub release ZIP.
#
# Install (once the tap is published):
#   brew tap melikhankundakci/tap
#   brew install --cask melikhankundakci/tap/fluxhid
#
# Stanza order follows the Cask Cookbook (zap before caveats) so
# `brew style` stays clean. No `license` stanza: it does not exist in the
# current Cask DSL.
cask "fluxhid" do
  version "1.0.8"
  sha256 "1d2aac52a442ca35a94d8a54f0d66fb0250f09318b36a58fc987fcd92d47540e"

  url "https://github.com/MelikhanKundakci/FluxHID/releases/download/v#{version}/FluxHID-#{version}-macOS-Universal.zip"
  name "FluxHID"
  desc "Native macOS control center for Corsair and Logitech peripherals"
  homepage "https://github.com/MelikhanKundakci/FluxHID"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "FluxHID.app"

  zap trash: [
    "~/Library/Application Support/FluxHID",
    "~/Library/Preferences/dev.fluxhid.app.plist",
  ]

  caveats <<~EOS
    FluxHID is currently ad-hoc signed without Apple notarization.
    If macOS blocks the first launch, run:
      xattr -cr /Applications/FluxHID.app
    Then grant Accessibility / Input Monitoring permissions in System Settings.
  EOS
end
