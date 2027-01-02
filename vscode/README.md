# VS Code

Run all commands below from the repository root (`~/Mars/dotfiles`).

Install [VS Code](https://code.visualstudio.com/download) and the LaTeX Workshop extension if needed.
Compare and back up any existing VS Code User Settings before linking:

```sh
mkdir -p "$HOME/Library/Application Support/Code/User"
ln -s "$PWD/vscode/settings.json" "$HOME/Library/Application Support/Code/User/settings.json"
```

Reload the VS Code window.
The shared settings include the latexmk recipe, `build/` output, auto-build on save and tab PDF viewing.
Build a real TeX project and check the PDF and SyncTeX navigation.
See [LaTeXmk](../latexmk/README.md).

User Settings changes now modify the tracked file; keep credentials and machine-specific paths out of it.
