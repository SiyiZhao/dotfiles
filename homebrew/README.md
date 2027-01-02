# Homebrew

Run all commands below from the repository root (`~/Mars/dotfiles`).

Install [Homebrew](https://brew.sh/) if needed and follow its shell setup instructions.
The [Brewfile](Brewfile) is a curated list, not a full inventory.

```sh
brew bundle check --file=homebrew/Brewfile --no-upgrade
brew bundle install --file=homebrew/Brewfile --no-upgrade
uv python install 3.13 --default
```

Use each project's required Python version; the shared Zsh configuration puts `~/.local/bin` first.
Avoid `brew bundle cleanup`, which may remove packages omitted from the file.
