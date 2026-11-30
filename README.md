# Homebrew tap

Casks for Amplify Interactions apps.

```sh
brew tap Mstormer/tap
brew trust Mstormer/tap
brew install --cask docuria   # Docuria
brew install --cask mstormer/tap/flick-player   # Flick, a fast video player
```

Recent Homebrew versions refuse to load casks from third-party taps until you trust the tap (`brew trust`).
Docuria updates itself after install (Sparkle), so `brew upgrade` is optional.
