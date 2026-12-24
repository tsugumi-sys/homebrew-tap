# tsugumi-sys Homebrew tap

Homebrew formulae for tools from [tsugumi-sys](https://github.com/tsugumi-sys).

## koyomi

[koyomi](https://github.com/tsugumi-sys/koyomi) is a terminal calendar for Google Calendar. Install it on macOS or Linux with Homebrew.

```sh
brew install tsugumi-sys/tap/koyomi
koyomi --help
```

Follow the [Google Calendar setup guide](https://github.com/tsugumi-sys/koyomi/blob/main/docs/providers/google.md) to sign in. Run `koyomi` to open your calendar.

## Maintaining the tap

The [koyomi release workflow](https://github.com/tsugumi-sys/koyomi/blob/main/.github/workflows/release.yml) generates `Formula/koyomi.rb` with download URLs and SHA-256 checksums for macOS and Linux on arm64 and amd64. See the [release guide](https://github.com/tsugumi-sys/koyomi/blob/main/docs/developers.md#homebrew-tap) for automatic and manual updates.
