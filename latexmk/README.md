# LaTeXmk

Shared LaTeXmk configuration lives at `latexmk/.latexmkrc`: it selects XeLaTeX (needed by ctex / xeCJK / fontspec documents), writes output to `build/`, and enables SyncTeX. 
Link it into the home directory:

```sh
ln -s "latexmk/.latexmkrc" "$HOME/.latexmkrc"
```

LaTeXmk reads `~/.latexmkrc` first and a project's own `.latexmkrc` afterwards, so a project overrides the defaults. 
For a pdfLaTeX-only paper, add a local `.latexmkrc` with:

```perl
$pdflatex = 'pdflatex -synctex=1 %O %S';
```

The VS Code LaTeX Workshop setup passes `-outdir=build` explicitly, which takes precedence over `$out_dir` for editor builds; the home file mainly fixes the engine and the location used by manual `latexmk` runs.
