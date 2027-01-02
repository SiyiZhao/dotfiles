# Set up a Mac

## 1. Download and install software from official sources

To run step 2, you need Apple Command Line Tools, Homebrew and a local copy of this repository.
Keep any apps you already have.

| Install first | What to do |
| --- | --- |
| Apple Command Line Tools | Run `xcode-select -p`. If missing, run `xcode-select --install` and finish the Apple installer. |
| [Homebrew](https://brew.sh/) | Follow the official installation instructions and run the printed shell setup command. Check `brew --version`. |
| [GitHub Desktop](https://desktop.github.com/download/) | Sign in and clone [dotfiles](https://github.com/SiyiZhao/dotfiles) via HTTPS into `~/Mars/dotfiles`. |

Install the following only when needed.
If network access requires [v2rayN](https://github.com/2dust/v2rayN/releases), set it up first.

| Use | Official downloads |
| --- | --- |
| Everyday work | [ChatGPT](https://chatgpt.com/download/), [Chrome](https://www.google.com/chrome/), [Obsidian](https://obsidian.md/download) |
| Editing and web development | [VS Code](https://code.visualstudio.com/download), [Node.js with npm](https://nodejs.org/en/download) |
| Video and remote access | [IINA](https://iina.io/), [网易 UU 远程](https://uuyc.163.com/) |
| NERSC certificates | [sshproxy](https://portal.nersc.gov/cfs/mfa/) macOS universal package |

## 2. Set up the shared environment with dotfiles

Run all commands in this section from the repository root (`~/Mars/dotfiles`).

### Install CLI tools and Python

The [Brewfile](homebrew/Brewfile) installs gh, git-lfs, git-filter-repo, wget and uv.
Use uv to install Python 3.13 alongside existing environments and make it the default for `python` and `python3` in new Zsh sessions.
uv manages the Python executables and symlinks in `~/.local/bin`; do not copy those links between machines.
The shared `.zshrc` puts this directory first in PATH and removes duplicate PATH entries.
Follow each project's own Python version requirements.

```sh
cd ~/Mars/dotfiles
brew bundle install --file=homebrew/Brewfile --no-upgrade
uv python install 3.13 --default
```

### Link shared settings

Preview the destinations for Zsh, Git, global ignore rules, SSH, LaTeXmk and VS Code.

```sh
zsh link.zsh
```

Review conflicts, especially existing Git and VS Code user settings.
The script keeps conflicting files, links other missing destinations, and exits nonzero if there are conflicts.
Compare and back up originals before retrying.

```sh
mkdir -p ~/.ssh
chmod 700 ~/.ssh
zsh link.zsh --apply
```

After resolving any conflicts, load and verify the shared environment:

```sh
source ~/.zshrc
python3 --version
uv run --no-project --python 3.13 python -V
git config --get user.name
git config --get user.email
```

Use `gh auth login` if needed.
Follow the [SSH module](ssh/README.md) to register new keys and test GitHub, NERSC, Sirius and Ceres.
Keep credentials and private keys outside Git.

### Optional setup

**Oh My Zsh** — Follow the [Zsh module](zsh/README.md) to install the optional framework.

**LaTeX** — If you need TeX and have no existing distribution, run `brew install --cask mactex-no-gui`.
Restart Terminal and VS Code.

- Run `zsh latexmk/check.zsh`.
  Expect `Page:1` for the Chinese test document.
- Follow the [VS Code module](vscode/README.md) to enable LaTeX Workshop and verify the shared settings.
- Build a paper and check the PDF, citations and SyncTeX navigation.
  See [the project override](latexmk/README.md) for pdfLaTeX.
