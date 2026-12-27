# Freddicus Homebrew tap

The tools that [Freddicus Game Studios](https://freddicusgames.com) built for itself and gives away. So far that's one: macsmart.

```sh
brew install --cask freddicus/tap/macsmart-app    # the Mac app
brew install freddicus/tap/macsmart               # the command
```

| Name | What it does |
|---|---|
| [`macsmart-app`](https://github.com/Freddicus/mac-usb-smart) (cask) | The Mac app. It looks for files on flash drives and memory cards that macOS won't open, checks that all of a device can be read, and reads the health of SATA drives in USB adapters. [What to expect of it](https://github.com/Freddicus/mac-usb-smart#before-you-count-on-it) Needs macOS 13 or later. |
| [`macsmart`](https://github.com/Freddicus/mac-usb-smart) (formula) | The same for the Terminal. Needs macOS 12 or later. |

They don't need each other: install either one, or both.

- **What gets installed:** the release files from GitHub, signed and notarized by Freddicus Game Studios, LLC. Homebrew checks their SHA-256.
- **smartmontools** gives drive-specific attribute names. The command installs it too; to skip it, add `--without-smartmontools`. For the app it's optional: `brew install smartmontools`. Everything else works the same without it.
- **Trust:** installing by the full name, as above, tells Homebrew to trust that one item, not the whole tap.
- **To update:** `brew update`, then `brew upgrade macsmart` or `brew upgrade --cask macsmart-app`
- **To remove the app:** `brew uninstall --cask macsmart-app`. That also turns off its helper. Your saved reports stay in `~/Library/Application Support/macsmart`.

Problems with macsmart itself go to [its own repository](https://github.com/Freddicus/mac-usb-smart/issues).
