# Mac setup

Use the checks to skip completed steps. Run repository commands from
`~/Mars/dotfiles`. Keep machine credentials out of Git.

## 1. Start with network and Git

Configure v2rayN if needed. Sign in to GitHub Desktop. Check
`xcode-select -p` and `git --version`. If command line tools are missing,
run `xcode-select --install` and wait for installation. Clone
[SiyiZhao/dotfiles](https://github.com/SiyiZhao/dotfiles) in Desktop
using HTTPS into `~/Mars/dotfiles`. SSH can wait until step 4.

### Air inventory, 24–25 December 2026

Already present, managed separately from the Brewfile. Original installer
channels were not recorded. These are suggested sources for a fresh Mac.

| Purpose | Applications | Fresh install |
| --- | --- | --- |
| Network and AI | v2rayN, ChatGPT | Upstream releases, OpenAI desktop download |
| Development | VS Code, GitHub Desktop | Official macOS downloads |
| Browser and notes | Chrome, Obsidian | Official macOS downloads |
| Video and remote access | IINA, UU Remote | Project and vendor downloads |
| Web projects | Node.js 26.15.1, npm 11.21.3 | nodejs.org installer, check project requirements |
| Git | Apple Git | Command Line Tools |

Keep existing apps. Check `node -v` and `npm -v` before installing Node.
Trackpad tap, Finder path bar, display scaling, F3 and Universal Control
were configured separately. Clone projects on demand. Leave Seafile off.

## 2. Install selected CLI tools

Install [Homebrew](https://brew.sh/) if absent. Follow its printed shell
setup for the current session. On Apple Silicon use
`eval "$(/opt/homebrew/bin/brew shellenv)"`.

```sh
cd ~/Mars/dotfiles
brew bundle check --file=homebrew/Brewfile --no-upgrade
# If tools are missing:
brew bundle install --file=homebrew/Brewfile --no-upgrade
brew bundle check --file=homebrew/Brewfile --no-upgrade
```

Homebrew Git coexists with Apple Git. Keep gh, git-lfs, git-filter-repo
and wget. Add pandoc, poppler or typst individually when a project needs
them. Defer compilers and filesystem drivers until required.

Use uv for new Python environments. The Pro used Python 3.13 as python3.
[Python 3.10 reached end of life](https://devguide.python.org/versions/).
Leave old environments intact. Respect project pins and lockfiles.

```sh
uv python install 3.13
uv run --no-project --python 3.13 python -V
# Inside a new project without an environment or a version requirement:
uv venv --python 3.13
```

## 3. Review and link

```sh
zsh link.zsh
zsh link.zsh --apply
```

Existing destinations are skipped with a nonzero exit. Compare files,
preserve local settings (including GitHub Desktop identity and credential
helpers), and move originals to a private backup before retrying.
Follow the [Git identity instructions](README.md#git). Put machine-specific
shell settings in ~/.zshrc.local. For LFS repositories run
`git lfs install --local` inside the project to avoid writing shared config.
Open a new Terminal and check:

```sh
type -a git brew uv
git config --get user.name
git config --get user.email
gh auth status
```

For GitHub CLI access use `gh auth login` if needed. Skip global Git
configuration changes when prompted. Desktop uses separate authentication.

Optional prompt and plugins, only if ~/.oh-my-zsh is absent:

```sh
git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
```

Restart Zsh. Conda is optional. For a custom prefix initialize it in
~/.zshrc.local. Local executables in ~/.local/bin work without uv or Conda.

## 4. SSH

Follow [the three-host guide](ssh/README.md). Test each service before
changing any repository remote.

## 5. LaTeX with VS Code

Check `which latexmk xelatex pdflatex bibtex synctex`. For a fresh Mac
install full TeX Live with `brew install --cask mactex-no-gui`. Skip if
MacTeX is already installed. Restart Terminal and VS Code.

1. Run `zsh latexmk/check.zsh` from this repository. Expect Page:1.
   The test uses bundled Fandol fonts. Check any custom fonts separately.
2. Install James-Yu.latex-workshop via Extensions. Merge
   [the settings](vscode/latex.json) into User Settings (JSON).
   Preserve other tools and recipes when merging arrays. Select latexmk
   as the first recipe for automatic builds.
3. In a paper directory run `latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex`.
   Check build/main.pdf, build/main.synctex.gz and for BibTeX papers
   build/main.bbl. Check the final log for unresolved citations and references.
4. In VS Code run Build LaTeX Project, open the PDF in a tab and test
   SyncTeX from the source and Ctrl-click from the PDF. For pdfLaTeX-only
   projects see [the local override](README.md#latexmk).
