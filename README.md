<div align="center">

<img src="https://raw.githubusercontent.com/burakboduroglu/macshelf/main/assets/macshelf-logo.svg" alt="MacShelf logo" width="130">

# homebrew-macshelf

**Homebrew cask tap for MacShelf, the keyboard-first clipboard shelf for the menu bar.**

[**Install →**](#install)

[![License](https://img.shields.io/badge/license-MIT-000?style=flat-square)](https://github.com/burakboduroglu/macshelf/blob/main/LICENSE)
![Homebrew](https://img.shields.io/badge/Homebrew-tap-000?style=flat-square&logo=homebrew)

</div>

---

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

## Releasing

Releases are cut by [release-please](https://github.com/googleapis/release-please)
in the [macshelf](https://github.com/burakboduroglu/macshelf) repository.
Merging its release pull request creates the tag and the GitHub release. The
`Release` workflow then builds the DMG and attaches `MacShelf-X.Y.Z.dmg` and
`MacShelf-X.Y.Z.dmg.sha256` to that release. The full flow is in the
[Releasing section of CONTRIBUTING.md](https://github.com/burakboduroglu/macshelf/blob/main/CONTRIBUTING.md#releasing).

The workflow's run summary prints the `version` and `sha256` lines for the cask.
Copy them into `Casks/macshelf.rb`:

```ruby
  version "X.Y.Z"
  sha256 "..."
```

Then commit and push this tap repository.

To check a downloaded DMG by hand:

```bash
shasum -a 256 MacShelf-X.Y.Z.dmg
```

<div align="center">
  <sub>Built by <a href="https://github.com/burakboduroglu">Burak Boduroğlu</a></sub>
</div>
