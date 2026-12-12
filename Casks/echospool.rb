# EchoSpool Homebrew Cask.
#
# Lives in MelikhanKundakci/homebrew-tap as Casks/echospool.rb
# (tap name: MelikhanKundakci/tap).
cask "echospool" do
  version "0.1.0"
  sha256 "275b489a287a35330a96a653c369eaf3056273568b2b7822841e95752402b08a"

  url "https://github.com/MelikhanKundakci/EchoSpool/releases/download/v#{version}/EchoSpool-#{version}.zip"
  name "EchoSpool"
  desc "Native macOS per-app audio rewind buffer with local on-device transcription and speaker labels"
  homepage "https://github.com/MelikhanKundakci/EchoSpool"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "EchoSpool.app"

  zap trash: [
    "~/Library/Application Support/EchoSpool",
    "~/Library/Preferences/com.melikhankundakci.echospool.plist",
    "~/Library/Caches/com.melikhankundakci.echospool",
  ]

  caveats <<~EOS
    EchoSpool is ad-hoc signed without Apple notarization.

    If macOS blocks the first launch, install with `--no-quarantine`
    or remove quarantine once:
      xattr -cr /Applications/EchoSpool.app
  EOS
end
