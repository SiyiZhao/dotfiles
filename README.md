# dotfiles

Start with the [Mac setup checklist](BOOTSTRAP.md).

## Zsh

The tracked Zsh configuration lives at `zsh/.zshrc`. Link it into the home
directory so changes made in this repository take effect in new interactive
shells:

```sh
ln -s "$PWD/zsh/.zshrc" "$HOME/.zshrc"
```

Machine-specific settings and secrets belong in `~/.zshrc.local`, which is
loaded automatically when present and is not stored in this repository.

## Git

Portable Git configuration lives at `git/.gitconfig`, and global ignore rules
live at `git/ignore`. Link both files into their standard locations:

```sh
ln -s "$PWD/git/.gitconfig" "$HOME/.gitconfig"
mkdir -p "$HOME/.config/git"
ln -s "$PWD/git/ignore" "$HOME/.config/git/ignore"
```

Machine-specific settings and secrets belong in `~/.gitconfig.local`, which is
included after the portable configuration and is not stored in this repository.
The include does not create that file. On a new machine, replace the example
values and create it with:

```sh
(
  umask 077
  git config --file "$HOME/.gitconfig.local" user.name "Your Name"
  git config --file "$HOME/.gitconfig.local" user.email "you@example.com"
)
```

Use `--file` for these personal values: `git config --global` writes to the
linked `~/.gitconfig` in this setup, which is tracked in dotfiles.

Do not set `core.excludesFile` unless intentionally replacing the linked
`~/.config/git/ignore`; Git uses that XDG path by default.

## LaTeXmk

Shared LaTeXmk configuration lives at `latexmk/.latexmkrc`: it selects XeLaTeX
(needed by ctex / xeCJK / fontspec documents), writes output to `build/`, and
enables SyncTeX. Link it into the home directory:

```sh
ln -s "$PWD/latexmk/.latexmkrc" "$HOME/.latexmkrc"
```

LaTeXmk reads `~/.latexmkrc` first and a project's own `.latexmkrc` afterwards,
so a project overrides the defaults. For a pdfLaTeX-only paper, add a local
`.latexmkrc` with:

```perl
$pdflatex = 'pdflatex -synctex=1 %O %S';
```

The VS Code LaTeX Workshop setup passes `-outdir=build` explicitly, which takes
precedence over `$out_dir` for editor builds; the home file mainly fixes the
engine and the location used by manual `latexmk` runs.

## Homebrew

Selected packages are managed in `homebrew/Brewfile`. With Homebrew installed,
run from the repository root:

```sh
# Check installed packages without requiring upgrades.
brew bundle check --file=homebrew/Brewfile --no-upgrade

# Install the selected packages.
brew bundle install --file=homebrew/Brewfile --no-upgrade
```

This is a curated list, not a full inventory. Avoid `brew bundle cleanup`, which
can remove installed packages omitted from the file.

## SSH

See [SSH setup](ssh/README.md) for GitHub, NERSC and Sirius.
The existing `bin/sshproxy` is the legacy NERSC v1.2.2 script. Keep it
as a fallback only. New Macs use the official universal package.
