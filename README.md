# rdvntpl/tap

Homebrew tap for apps by Rıdvan Topal.

## TidyMac

Deep clean and maintenance for your Mac, without the guesswork. Free, private (no network access,
no analytics), signed with Developer ID and notarized by Apple.

```sh
brew tap rdvntpl/tap
brew trust rdvntpl/tap        # Homebrew 7+ asks you to trust third-party taps once
brew install --cask tidymac
```

- Smart Scan of caches, logs and leftovers; developer cleanup (Xcode, npm, Homebrew, Gradle, Cargo…)
- Complete app uninstaller with leftover finder
- Large & old file finder, one-click maintenance, full history with CSV export
- Requires macOS 14 Sonoma or later (Apple silicon and Intel)

Update with `brew upgrade --cask tidymac`. Remove with `brew uninstall --cask tidymac`
(add `--zap` to also remove its logs and preferences).

Privacy policy: https://rdvntpl.github.io/tidymac/privacy-policy/ ·
Support development: https://buymeacoffee.com/rdvn.tpl

## Releasing a new version (maintainer)

1. In the TidyMac repo: `VERSION=x.y.z ./scripts/release.sh` (notarized DMG).
2. `gh release create tidymac-x.y.z TidyMac-x.y.z.dmg -R rdvntpl/homebrew-tap --title "TidyMac x.y.z"`
3. Update `version` and `sha256` in `Casks/tidymac.rb`, commit, push.
