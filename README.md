# Zerodha's Homebrew tap

[Homebrew](https://brew.sh) formulae for Zerodha's tools, for macOS and Linux.

## Kite CLI

```sh
brew install zerodha/tap/kite
```

`brew upgrade kite` installs new versions. For help and bugs, see [zerodha/kite-cli](https://github.com/zerodha/kite-cli).

## How it stays up to date

`.github/workflows/formula.yml` looks for a new release every hour. It checks that kite-cli's release workflow built the archives, tests the install on macOS and Linux, and then commits the new version. To update at once, run it by hand:

```sh
gh workflow run formula.yml --repo zerodha/homebrew-tap
```

GitHub stops the hourly run after 60 days without a commit. Running it by hand still works, and the Actions tab lets you turn the schedule back on.
