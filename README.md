# Arielkap Homebrew Tap

Official Homebrew Tap for CoreDeck and developer utilities by Armako Limited.

## Installation

Install CoreDeck (Cask) or ContextGuard (Formula):

```bash
brew install --cask Arielkap/tap/coredeck
brew install Arielkap/tap/contextguard
```

Or add the tap first:

```bash
brew tap Arielkap/tap
brew install --cask coredeck
brew install contextguard
```

## Available Packages

| Package | Type | Description | Version |
| :--- | :--- | :--- | :--- |
| [`coredeck`](Casks/coredeck.rb) | Cask | Apple Silicon HUD & remote Linux/VPS telemetry companion | `2.2.0` |
| [`beskar-tv-remote`](Casks/beskar-tv-remote.rb) | Cask | Native macOS Menu Bar Apple TV remote & `beskar-tv` CLI | `1.0.0` |
| [`contextguard`](Formula/contextguard.rb) | Formula | Zero-dependency linter for AI context repos, Markdown graphs & OPSEC | `0.2.1` |
