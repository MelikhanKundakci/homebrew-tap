cask "sighthook" do
  version "0.1.0"
  sha256 "4bc10c91914bff4ea80fe2952fa1d7c5676c06ccc66f09ffaf25d771e37e7739"

  url "https://github.com/MelikhanKundakci/SightHook/releases/download/v#{version}/SightHook-#{version}-universal.zip"
  name "SightHook"
  desc "Native macOS menu bar watcher with on-device Vision OCR"
  homepage "https://github.com/MelikhanKundakci/SightHook"

  depends_on macos: ">= :sonoma"

  app "SightHook.app"

  zap trash: [
    "~/Library/Application Support/SightHook",
    "~/Library/Preferences/com.melikhankundakci.sighthook.plist",
    "~/Library/Caches/com.melikhankundakci.sighthook",
    "~/Library/HTTPStorages/com.melikhankundakci.sighthook",
  ]
end
