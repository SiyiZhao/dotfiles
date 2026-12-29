# Git

Portable Git configuration lives at `git/.gitconfig`, and global ignore rules live at `git/ignore`. 
Link both files into their standard locations:

```sh
ln -s "git/.gitconfig" "$HOME/.gitconfig"
mkdir -p "$HOME/.config/git"
ln -s "git/ignore" "$HOME/.config/git/ignore"
```

Optional machine-specific overrides can be placed in `~/.gitconfig.local`.

Do not set `core.excludesFile` unless intentionally replacing the linked `~/.config/git/ignore`; Git uses that XDG path by default.
