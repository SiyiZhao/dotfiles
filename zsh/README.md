# Zsh

The tracked Zsh configuration lives at `zsh/.zshrc`.
Assuming the working directory is the repository root, link it into the home directory so changes made in this repository take effect in new interactive shells:

```sh
ln -s "$PWD/zsh/.zshrc" "$HOME/.zshrc"
```

Optionally install Oh My Zsh and reload the configuration:

```sh
test -e ~/.oh-my-zsh || git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
source ~/.zshrc
```

Machine-specific settings and secrets belong in `~/.zshrc.local`, which is loaded automatically when present and is not stored in this repository.
