#!/bin/zsh
# Preview by default. Never replace an existing file or symlink.
set -eu
root=${0:A:h}
[[ $# == 0 || ( $# == 1 && $1 == --apply ) ]] || exit 2
apply=${1:-}
conflicts=0
link_one() {
  local src="$root/$1" dst="$HOME/$2"
  [[ -f "$src" ]] || { print -u2 "Missing $src"; exit 1; }
  if [[ -L "$dst" && "$dst" -ef "$src" ]]; then
    print "OK $dst"
  elif [[ -e "$dst" || -L "$dst" ]]; then
    print -u2 "Keep existing $dst (compare with $src)"
    conflicts=1
  elif [[ "$apply" == --apply ]]; then
    mkdir -p "${dst:h}"
    ln -s "$src" "$dst"
    print "Linked $dst -> $src"
  else
    print "Would link $dst -> $src"
  fi
}
link_one zsh/.zshrc .zshrc
link_one git/.gitconfig .gitconfig
link_one git/ignore .config/git/ignore
link_one ssh/config .ssh/config
link_one latexmk/.latexmkrc .latexmkrc
link_one vscode/settings.json 'Library/Application Support/Code/User/settings.json'
exit $conflicts
