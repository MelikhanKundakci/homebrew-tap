# MelikhanKundakci Homebrew Tap

Personal Homebrew casks.

## ParqLens

Native macOS tabular data explorer powered by DuckDB.

```bash
brew tap melikhankundakci/tap
brew trust --cask melikhankundakci/tap/parqlens
brew install --cask parqlens
```

ParqLens 1.0.0 is ad-hoc signed and not notarized. See the cask caveats for the
macOS first-launch flow and the quarantine removal needed if Gatekeeper kills the
bundled `parqlens` CLI helper. Quick Look is scoped to Parquet, JSONL/NDJSON,
DuckDB, and SQLite; macOS keeps its native CSV/TSV preview.

## FluxHID

The existing FluxHID cask remains available:

```bash
brew install --cask melikhankundakci/tap/fluxhid
```
