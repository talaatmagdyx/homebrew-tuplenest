# Homebrew tap for TupleNest

[TupleNest](https://github.com/talaatmagdyx/TupleNest) is a desktop SQL client for PostgreSQL.

```sh
brew trust talaatmagdyx/tuplenest
brew install --cask talaatmagdyx/tuplenest/tuplenest
```

Homebrew asks you to trust a tap before it loads casks from it, so run the first line once.

TupleNest is not notarized yet. On first launch macOS says it "could not verify TupleNest is free of malware": click **Done**, then open **System Settings › Privacy & Security** and click **Open Anyway**.

TupleNest updates itself, so `brew upgrade` leaves it alone unless you pass `--greedy`.

To remove it and its settings:

```sh
brew uninstall --zap --cask tuplenest
```
