# Zsh

Run all commands below from the repository root (`~/Mars/dotfiles`).

Compare and back up any existing `~/.zshrc`, then link:

```sh
ln -s "$PWD/zsh/.zshrc" "$HOME/.zshrc"
```

Install the optional Oh My Zsh framework if wanted:

```sh
test -e ~/.oh-my-zsh || git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
source ~/.zshrc
```

The shared configuration supports optional Conda, Homebrew and user-installed CLI tools.
It deduplicates `PATH` and prefers `~/.local/bin`.
Machine-specific settings can remain in `~/.zshrc.local`; do not commit them.
