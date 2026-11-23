# dotfiles

Personal configuration files and environment setup.

## Zsh

The tracked Zsh configuration lives at `zsh/.zshrc`. Link it into the home
directory so changes made in this repository take effect in new interactive
shells:

```sh
ln -s "$PWD/zsh/.zshrc" "$HOME/.zshrc"
```

Machine-specific settings and secrets belong in `~/.zshrc.local`, which is
loaded automatically when present and is not stored in this repository.

## Git

Portable Git configuration lives at `git/.gitconfig`, and global ignore rules
live at `git/ignore`. Link both files into their standard locations:

```sh
ln -s "$PWD/git/.gitconfig" "$HOME/.gitconfig"
mkdir -p "$HOME/.config/git"
ln -s "$PWD/git/ignore" "$HOME/.config/git/ignore"
```

Machine-specific settings and secrets belong in `~/.gitconfig.local`, which is
included after the portable configuration and is not stored in this repository.
The include does not create that file. On a new machine, replace the example
values and create it with:

```sh
(
  umask 077
  git config --file "$HOME/.gitconfig.local" user.name "Your Name"
  git config --file "$HOME/.gitconfig.local" user.email "you@example.com"
)
```

Use `--file` for these personal values: `git config --global` writes to the
linked `~/.gitconfig` in this setup, which is tracked in dotfiles.

Do not set `core.excludesFile` unless intentionally replacing the linked
`~/.config/git/ignore`; Git uses that XDG path by default.

## Homebrew

Selected packages are managed in `homebrew/Brewfile`. With Homebrew installed,
run from the repository root:

```sh
# Check installed packages without requiring upgrades.
brew bundle check --file=homebrew/Brewfile --no-upgrade

# Install the selected packages.
brew bundle install --file=homebrew/Brewfile --no-upgrade
```

This is a curated list, not a full inventory. Avoid `brew bundle cleanup`, which
can remove installed packages omitted from the file.

## SSH Proxy (NERSC)

`bin/sshproxy` is NERSC's [sshproxy](https://docs.nersc.gov/connect/mfa/#sshproxy)
client script (v1.2.2), vendored verbatim so the command survives a machine
rebuild. It exchanges your NERSC password + OTP for a short-lived certificate,
and is what `ssh nersc` needs once the certificate has expired.

`~/.local/bin` is already on `PATH` (it is added by `~/.local/bin/env`, which
`zsh/.zshrc` sources), so install it by linking the script there:

```sh
ln -s "$PWD/bin/sshproxy" "$HOME/.local/bin/sshproxy"
```

Usage:

```sh
sshproxy        # prompts for password + OTP, writes ~/.ssh/nersc{,.pub,-cert.pub}
ssh nersc       # ~/.ssh/config uses IdentityFile ~/.ssh/nersc
```

The certificate is valid for about 24 hours; when `ssh nersc` starts asking for
a password + OTP again, run `sshproxy` once. Inspect the current window with:

```sh
ssh-keygen -L -f ~/.ssh/nersc-cert.pub
```

Options: `-u <user>` overrides the NERSC username (default `$USER`), `-o <file>`
sets the key path instead of `~/.ssh/nersc`, and `-a` also loads the key into
`ssh-agent`. If NERSC publishes a newer script, re-download it and diff against
the vendored copy:

```sh
curl -fsSL https://portal.nersc.gov/cfs/mfa/legacy/sshproxy.sh | diff -u bin/sshproxy -
```
