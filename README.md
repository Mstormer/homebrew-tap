# Homebrew tap

Casks for Amplify Interactions apps.

```sh
brew tap Mstormer/tap
brew trust Mstormer/tap
brew install --cask docuria   # Docuria
brew install --cask mstormer/tap/flick   # Flick, a fast video player (use the full name: the official Homebrew cask "flick" is a different app)
```

Recent Homebrew versions refuse to load casks from third-party taps until you trust the tap (`brew trust`).
Docuria updates itself after install (Sparkle), so `brew upgrade` is optional.
