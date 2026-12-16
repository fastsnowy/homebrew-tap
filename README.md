# homebrew-tap

Homebrew tap for [marin](https://github.com/fastsnowy/marin) (macOS, Apple Silicon).

```bash
brew install --cask fastsnowy/tap/marin
```

`Casks/marin.rb` follows the latest marin release: the `update` workflow runs `update.sh` every 6 hours, installs the cask on macOS, and commits the new version and checksum.
