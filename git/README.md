# Git

Run all commands below from the repository root (`~/Mars/dotfiles`).

Install Apple Command Line Tools (`xcode-select --install`) if Git is missing.
For Git LFS and optional CLI tools, see [Homebrew](../homebrew/README.md).

Compare and back up any existing destination files, then link the configuration and global ignore rules (do not overwrite files):

```sh
ln -s "$PWD/git/.gitconfig" "$HOME/.gitconfig"
mkdir -p "$HOME/.config/git"
ln -s "$PWD/git/ignore" "$HOME/.config/git/ignore"
git config --get user.name
git config --get user.email
```

The shared file sets the personal commit identity, Git LFS filters and `overleaf-sync` alias.
Use `git config --local` for a different identity in a project.
Optional machine-specific settings can live in `~/.gitconfig.local`; Git includes it last.
`git config --global` can modify the tracked file, so keep credentials outside it.
Git uses `~/.config/git/ignore` by default.
