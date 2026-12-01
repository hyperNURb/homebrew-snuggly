# Homebrew tap for Snuggly

[Snuggly](https://snuggly.uikraft.com) is a free clipboard manager for macOS 26 or later.

## Install

```sh
brew install --cask hypernurb/snuggly/snuggly
```

The cask downloads the same notarized ZIP as the website. Snuggly updates itself with Sparkle, so `brew upgrade` skips it unless you add `--greedy`.

## Uninstall

```sh
brew uninstall --cask snuggly
```

Add `--zap` to also remove the history, caches and preferences. The encryption key stays in your login Keychain (service `com.snuggly.Snuggly.clipkey`). Remove it in Keychain Access.

## Support

Email snuggly@uikraft.com. Privacy details: https://snuggly.uikraft.com/privacy
