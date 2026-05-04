# Homebrew Tap for MacShelf

This repository contains the Homebrew Cask for [MacShelf](https://github.com/burakboduroglu/macshelf), a native macOS clipboard shelf for text and images.

## Install

```bash
brew tap burakboduroglu/macshelf
brew install --cask macshelf
```

## Upgrade

```bash
brew update
brew upgrade --cask macshelf
```

## Release Checklist

1. Build the DMG in the MacShelf app repository.
2. Publish a GitHub Release on `burakboduroglu/macshelf` with a tag like `v0.1.0`.
3. Upload `MacShelf-0.1.0.dmg` to that release.
4. Update `Casks/macshelf.rb` with the new `version` and `sha256`.
5. Commit and push this tap repository.

To calculate the checksum:

```bash
shasum -a 256 dist/MacShelf-0.1.0.dmg
```
