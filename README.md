# Jokalala Homebrew tap

Homebrew formula for the [Jokalala](https://www.jokalala.com) static code security analyzer CLI.

This tap currently installs `jokalala-cli` **0.4.4**. `0.4.5` is not published.

The formula downloads native archives for macOS Apple Silicon, macOS Intel, Linux ARM64, and Linux x64.

```bash
brew install jkalala/tap/jokalala-cli
jokalala --version
```

`--version` should print `jokalala 0.4.4`.

Upgrade with `brew upgrade jokalala-cli`.

Binaries come from the public download mirror
[`cli-v0.4.4`](https://github.com/jkalala/jokalala-releases/releases/tag/cli-v0.4.4):

- `jokalala-0.4.4-darwin-arm64.tar.gz`
- `jokalala-0.4.4-darwin-x64.tar.gz`
- `jokalala-0.4.4-linux-arm64.tar.gz`
- `jokalala-0.4.4-linux-x64.tar.gz`

Homebrew checks each file against the SHA-256 recorded in [`Formula/jokalala-cli.rb`](Formula/jokalala-cli.rb).

The source repository `jkalala/jokalala` is private. Public installs use this tap, npm, Scoop, or the [release mirror](https://github.com/jkalala/jokalala-releases).

Other published CLI channels: npm `0.4.4`, Scoop `0.4.4`, GitHub Action `1.0.4` (CLI `0.4.4`), GHCR `0.4.4`, PyPI `0.4.4`. WinGet `Jokalala.JokalalaCLI` currently serves `0.3.9`.

`jkalala` is the project's GitHub namespace. Support: support@jokalala.com
