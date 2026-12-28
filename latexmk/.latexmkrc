# Shared LaTeXmk configuration, linked to ~/.latexmkrc (see README).
# XeLaTeX is the default because most documents here use ctex/xeCJK/fontspec.
# A project's own .latexmkrc is read after this file and overrides its values;
# put `$pdflatex = 'pdflatex -synctex=1 %O %S';` there for a pdfLaTeX-only paper.
$pdf_mode = 1;
$pdflatex = 'xelatex -synctex=1 %O %S';
$out_dir = 'build';
