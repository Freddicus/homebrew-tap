# Freddicus Homebrew tap

```sh
brew install freddicus/tap/macsmart
```

| Formula | What it does |
|---|---|
| [`macsmart`](https://github.com/Freddicus/mac-usb-smart) | Reads SMART health data from SATA drives in USB adapters, and runs the drive's own self-tests. Needs macOS 12 or later. |

- **What gets installed:** the release binary from GitHub, signed and notarized by Freddicus Game Studios, LLC. Homebrew checks its SHA-256.
- **smartmontools** is installed too, for drive-specific attribute names. To skip it, add `--without-smartmontools`; everything else works the same.
- **Trust:** installing by the full name, as above, tells Homebrew to trust that one formula, not the whole tap.
- **To update:** `brew update && brew upgrade macsmart`

Problems with `macsmart` itself go to [its own repository](https://github.com/Freddicus/mac-usb-smart/issues).
