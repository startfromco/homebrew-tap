# Start From Homebrew Tap

Homebrew casks for the Mac apps made by [Start From](https://github.com/startfromco).

- [Neuron](#neuron): a local-first Markdown notes app
- [Backstage](#backstage): one place to manage Agent Skills and MCP servers

You need [Homebrew](https://brew.sh). There is no need to run `brew tap` first. Use the full names shown below: Homebrew 6 and later then trusts just that one app, not everything in this tap.

These apps are not signed or notarised by Apple, so macOS would normally refuse to open them. Each cask removes the quarantine mark macOS puts on downloads, so that the app opens.

## Neuron

[Neuron](https://github.com/startfromco/neuron) is a local-first Markdown notes app. Your notes stay in a plain folder of Markdown files, called a Notebook, that you and your AI agents can both read and write.

**Requirements:** a Mac with Apple silicon and macOS 13 Ventura or later.

**Release notes:** <https://github.com/startfromco/neuron/releases>

There are two casks. Install one or the other; they share the same app data.

| Cask | What you get |
| ---- | ------------ |
| `neuron` | Releases only: the versions meant for everyone |
| `neuron@pre` | The newest version, Pre-releases included: for trying what the next Release will hold |

The commands below are for `neuron`. For Pre-releases, write `neuron@pre` in its place.

### Install

```sh
brew install --cask startfromco/tap/neuron
```

### Update

```sh
brew upgrade --cask startfromco/tap/neuron
```

### Switch between the two

Uninstall the one you have, without `--zap` so that your app data stays, then install the other:

```sh
brew uninstall --cask startfromco/tap/neuron
brew install --cask startfromco/tap/neuron@pre
```

### Uninstall

Remove the app and keep its app data (your list of Notebooks, open Tabs and search index), ready for the next install:

```sh
brew uninstall --cask startfromco/tap/neuron
```

Remove the app and its app data:

```sh
brew uninstall --zap --cask startfromco/tap/neuron
```

Neither command ever touches your Notebooks: they are your own folders, and stay where they are.

## Backstage

[Backstage](https://github.com/startfromco/darkmatter) (formerly Dark Matter) is one place to manage every Agent Skill and MCP server on your Mac, and to choose which ones each project's coding agents load. Early versions still carry the name Dark Matter once installed.

**Requirements:** a Mac with Apple silicon or an Intel processor, and macOS 13 Ventura or later.

**Release notes:** <https://github.com/startfromco/darkmatter/releases>

### Install

```sh
brew install --cask startfromco/tap/backstage
```

### Update

```sh
brew upgrade --cask startfromco/tap/backstage
```

### Uninstall

Remove the app and keep its app data:

```sh
brew uninstall --cask startfromco/tap/backstage
```

Remove the app and its app data:

```sh
brew uninstall --zap --cask startfromco/tap/backstage
```

Neither command touches your Library of Skills and MCP servers, which is in `~/.backstage` (`~/.dark-matter` in early versions).

## For maintainers

### Adding a package

1. Copy `templates/formula.rb.template` to `Formula/<name>.rb` (or `templates/cask.rb.template` to `Casks/<name>.rb`).
2. Fill in the URL and `sha256`, and for a formula its test block.
3. Commit it on a branch, then check it through a temporary tap of this checkout:

   ```sh
   brew tap startfromco/local "$PWD"
   brew trust startfromco/local
   brew style startfromco/local/<name>
   brew audit --strict startfromco/local/<name>
   brew install startfromco/local/<name>
   brew test startfromco/local/<name>        # formulae only
   ```

   Afterwards, clean up:

   ```sh
   brew uninstall startfromco/local/<name>
   brew untrust startfromco/local
   brew untap startfromco/local
   ```

4. Add a section for it to this README.
5. Open a PR. CI runs `brew test-bot`.

### Releasing a new version

- **Neuron:** nothing to do here. [Neuron's own release workflow](https://github.com/startfromco/neuron) writes the version and checksum into its casks, so do not edit those two lines by hand.
- **Backstage:** once its GitHub Release is published (not a draft), run `scripts/update-cask.sh <version>`, then commit the change to `Casks/backstage.rb` and open a PR.

## License

MIT
