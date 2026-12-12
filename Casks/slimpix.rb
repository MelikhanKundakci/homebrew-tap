# SlimPix Homebrew Cask.
#
# Lives in the tap repo MelikhanKundakci/homebrew-tap as Casks/slimpix.rb
# (tap name: melikhankundakci/tap). The release workflow publishes
# slimpix-v<version>-<target>.tar.gz per platform; the macOS archives
# contain the SlimPix.app bundle.
cask "slimpix" do
  version "1.0.0"

  on_arm do
    sha256 "a81f26fb5f94487096b6c55c379d76cc353c8f873b30a617a5494c583da0e7bf"
    url "https://github.com/MelikhanKundakci/SlimPix/releases/download/v#{version}/slimpix-v#{version}-aarch64-apple-darwin.tar.gz"
  end

  on_intel do
    sha256 "5843e8db035d58f251b69cf2d4d06ffaa1867239a899132a18652b05550fe284"
    url "https://github.com/MelikhanKundakci/SlimPix/releases/download/v#{version}/slimpix-v#{version}-x86_64-apple-darwin.tar.gz"
  end
  name "SlimPix"
  desc "Fast native offline desktop image compressor (PNG/JPEG/WebP/AVIF, HEIC input)"
  homepage "https://github.com/MelikhanKundakci/SlimPix"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "SlimPix.app"

  zap trash: [
    "~/Library/Application Support/SlimPix",
    "~/Library/Preferences/dev.slimpix.app.plist",
    "~/Library/Caches/dev.slimpix.app",
  ]

  caveats <<~EOS
    SlimPix is ad-hoc signed without Apple notarization.

    If macOS blocks the first launch, right-click the app and choose
    "Open", or remove quarantine once:
      xattr -cr /Applications/SlimPix.app
  EOS
end
