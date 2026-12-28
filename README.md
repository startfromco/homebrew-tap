# Start From Homebrew Tap

Homebrew formulae and casks for [Start From](https://github.com/startfromco) open source tooling.

## Install

```sh
brew tap startfromco/tap
brew install <formula>        # CLI tools
brew install --cask <cask>    # macOS apps
```

Or in one step, without tapping first:

```sh
brew install startfromco/tap/<name>
```

## Available

| Name | Type | Description |
| ---- | ---- | ----------- |
| `backstage` | Cask | [Backstage](https://github.com/startfromco/backstage) (formerly `dark-matter`): manage Agent Skills and MCP servers from one central console |

## Adding a package

1. Copy `templates/formula.rb.template` to `Formula/<name>.rb` (or `templates/cask.rb.template` to `Casks/<name>.rb`).
2. Fill in the URL, `sha256`, and test block.
3. Check it locally:
   ```sh
   brew tap startfromco/tap .   # point brew at this checkout
   brew audit --strict --new startfromco/tap/<name>
   brew install --build-from-source startfromco/tap/<name>
   brew test startfromco/tap/<name>
   ```
4. Open a PR. CI runs `brew test-bot`.

## Releasing a new version

```sh
brew bump-formula-pr --url=<new tarball url> startfromco/tap/<name>
# casks:
brew bump-cask-pr --version <x.y.z> startfromco/tap/<name>
```

## License

MIT
