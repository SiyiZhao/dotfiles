# LaTeXmk

Run all commands below from the repository root (`~/Mars/dotfiles`).

Install MacTeX if TeX is missing:

```sh
brew install --cask mactex-no-gui
```

Compare and back up any existing `~/.latexmkrc`, then link the configuration and run the smoke test:

```sh
ln -s "$PWD/latexmk/.latexmkrc" "$HOME/.latexmkrc"
zsh latexmk/check.zsh
```

Expect `Page:1`.
The shared configuration uses XeLaTeX, `build/` output and SyncTeX.
A project's own `.latexmkrc` is loaded after the home file.
For a pdfLaTeX-only paper, set the project override:

```perl
$pdflatex = 'pdflatex -synctex=1 %O %S';
```

For editor compilation, see [VS Code](../vscode/README.md).
