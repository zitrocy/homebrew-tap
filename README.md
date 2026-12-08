# zitrocy/homebrew-tap

Homebrew formulae for [zitrocy](https://github.com/zitrocy)'s tools.

## Install

```sh
brew install zitrocy/tap/gcrun
```

Or tap first, then install:

```sh
brew tap zitrocy/tap
brew install gcrun
```

## Formulae

| Formula | What it is | Upstream |
|---------|------------|----------|
| `gcrun` | A k9s-style terminal UI and CLI for Google Cloud Run: services, live logs, revisions/traffic, and a guarded canary | [zitrocy/gcrun](https://github.com/zitrocy/gcrun) |

`gcrun` reuses your existing `gcloud` login, so sign in with
`gcloud auth login` and it picks up the active project:

```sh
gcrun                 # TUI for the active project
gcrun -p my-project   # explicit project
gcrun --version
gcrun help            # CLI commands: canary, watch, advisor
```

Prebuilt binaries for macOS and Linux (arm64 and amd64) come straight from each
GitHub release and are checked against the release `checksums.txt` by sha256 in
the formula.

## Upgrade and remove

```sh
brew update && brew upgrade gcrun
brew uninstall gcrun
brew untap zitrocy/tap
```

## How the tap is updated

Each `gcrun` release renders `Formula/gcrun.rb` in the upstream repository
([`scripts/release.sh`](https://github.com/zitrocy/gcrun/blob/main/scripts/release.sh))
and copies it here when the release job holds a token that can write to this
repository. Otherwise the rendered formula stays in the release build's `dist/`
directory, and a new version is published by copying it into `Formula/gcrun.rb`
(only `version` and the four `sha256` values change).

## License

Each formula installs the tool it points to; `gcrun` is MIT-licensed. See
[zitrocy/gcrun](https://github.com/zitrocy/gcrun) for details.
