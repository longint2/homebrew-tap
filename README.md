# homebrew-tap

Official Homebrew tap for [`longint2`](https://github.com/longint2) open-source CLI tools.

## Formulae

| Formula | Description | Repository |
| :--- | :--- | :--- |
| `deckc` | Agent-native headless PPT compiler with deterministic layout linting | [longint2/deckc](https://github.com/longint2/deckc) |

## Installation

Install `deckc` directly:

```bash
brew install longint2/tap/deckc
```

Or tap first and then install:

```bash
brew tap longint2/tap
brew install deckc
```

## Supported Platforms

Prebuilt binaries are currently provided for:
- macOS Apple Silicon (`arm64`)
- Linux (`x86_64`)

For other platforms or to build from source (Rust 1.88+), see [longint2/deckc](https://github.com/longint2/deckc).

## Upgrading

```bash
brew update
brew upgrade longint2/tap/deckc
```

## License

MIT — see [LICENSE](LICENSE).
