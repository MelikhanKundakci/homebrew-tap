cask "parqlens" do
  version "1.0.0"
  sha256 "f6156c582539069b1773db1e6d02e7fc44ba7d5b7b47ea19bbe82c8bee6b3f1e"

  url "https://github.com/MelikhanKundakci/ParqLens/releases/download/v#{version}/ParqLens-#{version}.zip"
  name "ParqLens"
  desc "Native macOS tabular data explorer powered by DuckDB"
  homepage "https://github.com/MelikhanKundakci/ParqLens"

  depends_on macos: :sonoma

  app "ParqLens.app"
  binary "#{appdir}/ParqLens.app/Contents/Helpers/parqlens"

  zap trash: [
    "~/Library/Preferences/com.parqlens.app.plist",
    "~/Library/Caches/com.parqlens.app",
    "~/Library/Saved Application State/com.parqlens.app.savedState",
  ]

  caveats <<~EOS
    ParqLens is ad-hoc signed and not notarized.

    macOS 15+ first launch:
      1. Open ParqLens once.
      2. Open System Settings -> Privacy & Security.
      3. Choose "Open Anyway" for ParqLens.

    Or explicitly remove quarantine for the installed app:
      xattr -dr com.apple.quarantine /Applications/ParqLens.app

    If Gatekeeper kills the bundled parqlens CLI helper after a Homebrew
    install, the same quarantine removal is required:
      xattr -dr com.apple.quarantine /Applications/ParqLens.app

    Quick Look is scoped to Parquet, JSONL/NDJSON, DuckDB, and SQLite.
    macOS keeps its native CSV/TSV preview. The ad-hoc Quick Look extension
    may show a one-time unverified-extension prompt.

    Official Homebrew cask support requires Developer ID notarization.
  EOS
end
