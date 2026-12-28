#!/bin/zsh
set -eu
work=$(mktemp -d)
print "LaTeX test directory: $work"
cd "$work"
cat > test.tex <<'TEX'
\documentclass[fontset=fandol]{ctexart}
\begin{document}
\section{中文测试}\label{sec}
参见第~\ref{sec}~节。 $b_\phi=2\delta_c(b_1-p)$
\end{document}
TEX
latexmk -pdf -interaction=nonstopmode -halt-on-error test.tex >run.log || { tail -30 run.log; exit 1; }
[[ -s build/test.pdf && -s build/test.synctex.gz ]]
grep -q 'This is XeTeX' build/test.log
! grep -E 'undefined references|Missing character:' build/test.log || exit 1
synctex view -i "4:1:$PWD/test.tex" -o build/test.pdf | grep '^Page:'
