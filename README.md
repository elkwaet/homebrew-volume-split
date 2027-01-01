# homebrew-volume-split

Homebrew tap for [Volume Split](https://github.com/elkwaet/Volume-Split-MacOS), a menu bar app that sets the volume of each application separately on macOS.

## Install

```sh
brew tap elkwaet/volume-split
brew install --cask volume-split
```

Volume Split is not notarized by Apple. The cask removes the quarantine flag so macOS does not block the first launch.

## Update

```sh
brew upgrade --cask volume-split
```

## Uninstall

```sh
brew uninstall --cask volume-split
brew untap elkwaet/volume-split
```

This repository is updated automatically at each release of Volume Split.
