# Git

Portable Git configuration lives at `git/.gitconfig`, and global ignore rules live at `git/ignore`.
Assuming the working directory is the repository root, link both files into their standard locations:

```sh
ln -s "$PWD/git/.gitconfig" "$HOME/.gitconfig"
mkdir -p "$HOME/.config/git"
ln -s "$PWD/git/ignore" "$HOME/.config/git/ignore"
```

Optional machine-specific overrides can be placed in `~/.gitconfig.local`.

Do not set `core.excludesFile` unless intentionally replacing the linked `~/.config/git/ignore`; Git uses that XDG path by default.
