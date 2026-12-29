# Homebrew

Selected packages are managed in `homebrew/Brewfile`. 
With Homebrew installed, run from the repository root:

```sh
# Check installed packages without requiring upgrades.
brew bundle check --file=homebrew/Brewfile --no-upgrade

# Install the selected packages.
brew bundle install --file=homebrew/Brewfile --no-upgrade
```

This is a curated list, not a full inventory. 
Avoid `brew bundle cleanup`, which can remove installed packages omitted from the file.
