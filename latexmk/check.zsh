#!/bin/zsh
set -eu
work=$(mktemp -d)
cleanup() {
  local rc=$?
  if (( rc != 0 )); then
    print -u2 "LaTeX test failed (exit $rc)"
    if [[ -f "$work/run.log" ]]; then
      tail -30 "$work/run.log" >&2
    fi
  fi
  rm -rf -- "$work"
}
trap cleanup EXIT
print "LaTeX test directory: $work"
cd "$work"
cat > test.tex <<'TEX'
\documentclass[fontset=fandol]{ctexart}
\begin{document}
\section{中文测试}\label{sec}
参见第~\ref{sec}~节。 $b_\phi=2\delta_c(b_1-p)$
\end{document}
TEX
latexmk -pdf -interaction=nonstopmode -halt-on-error test.tex >run.log 2>&1
[[ -s build/test.pdf && -s build/test.synctex.gz ]]
grep -q 'This is XeTeX' build/test.log
if grep -E 'undefined references|Missing character:' build/test.log; then
  exit 1
fi
synctex view -i "4:1:$PWD/test.tex" -o build/test.pdf | grep '^Page:'
