# Taar Homebrew tap

Install the Taar CLI development preview:

```sh
brew install taar-ai/tap/taar
taar --help
```

The current formula installs a **development preview**, not a stable release. It supports macOS Apple Silicon and Linux x86-64, and installs Homebrew's Node dependency. See the [release notes](https://github.com/taar-ai/taar-cli/releases/tag/v0.1.0-dev.3) for validation and limitations. The CLI is subject to the license included with its release.

Update with `brew update && brew upgrade taar`. To use another Taar installation, provide matching `--api-url` and `--router-url` overrides; do not put API keys in command arguments.
