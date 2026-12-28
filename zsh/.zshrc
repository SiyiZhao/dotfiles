# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="bira"
HYPHEN_INSENSITIVE="true"
plugins=(git)

if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  source "$ZSH/oh-my-zsh.sh"
fi

# Load the first available Conda installation.
for _prefix in "$HOME/opt/anaconda3" "$HOME/miniforge3" "$HOME/miniconda3" "$HOME/anaconda3" /opt/anaconda3 /opt/miniconda3 /opt/homebrew/Caskroom/miniforge/base; do
  if [[ -x "$_prefix/bin/conda" ]]; then
    if _hook=$("$_prefix/bin/conda" shell.zsh hook 2>/dev/null); then
      eval "$_hook"
    elif [[ -r "$_prefix/etc/profile.d/conda.sh" ]]; then
      source "$_prefix/etc/profile.d/conda.sh"
    else
      path=("$_prefix/bin" $path)
    fi
    break
  fi
done
unset _prefix _hook

# Prefer Homebrew tools to binaries provided by the base Conda environment.
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# Works before any installer creates ~/.local/bin/env.
typeset -U path
path=("$HOME/.local/bin" $path)
if [[ -d /Library/TeX/texbin ]]; then
  path+=(/Library/TeX/texbin)
fi

# Put machine-specific settings and secrets here. This file is not managed by
# the dotfiles repository.
if [[ -r "$HOME/.zshrc.local" ]]; then
  source "$HOME/.zshrc.local"
fi
