# dotfiles

Managed with [chezmoi](https://www.chezmoi.io/) and [mise](https://mise.jdx.dev/).

## Quick Start (Ubuntu / WSL)

Fresh environment setup in one command:

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b "${HOME}/.local/bin" init --apply nepia0318
```

To test a specific branch (e.g., before merging to `main`):

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b "${HOME}/.local/bin" init --branch refactor/chezmoi-mise --apply nepia0318
```

> [!NOTE]
> On WSL, after `/etc/wsl.conf` is applied for the first time, restart the distribution from PowerShell to apply `appendWindowsPath = false` and `systemd = true`:
>
> ```powershell
> wsl -t Ubuntu-26.04
> ```

## What Gets Installed & Managed

- **Base OS packages (`apt`)**: minimal toolchain (`zsh`, `git`, `build-essential`, `curl`, `jq`, `xsel`, `wslu` on WSL, etc.) defined in `home/.chezmoidata/packages.yaml`
- **Runtimes & CLI tools (`mise`)**: Go, Java (GraalVM Community 21), Node.js (LTS), Python + `uv`, Rust (stable), `bat`, `bottom`, `delta`, `fd`, `fzf`, `gh`, `glow`, `neovim`, `ripgrep`, `sheldon`, `starship`, `superfile`, `yq`, `zoxide`
- **Shell & Prompt**: Zsh (`ZDOTDIR=~/.config/zsh`) + Sheldon (`zsh-defer`, `zsh-completions`, `zsh-autosuggestions`, `fast-syntax-highlighting`) + Starship
- **Editor & Git**: Neovim (`lazy.nvim`, `nightfox.nvim`, `nvim-treesitter`, `previm`), Git (`delta` pager, WSL credential helper when on WSL)
- **VS Code**: Managed via VS Code Settings Sync (WSL CLI `code` is automatically exposed in `PATH`)

## Daily Workflow

```sh
# Pull latest dotfiles and apply changes
chezmoi update

# Edit a managed file, preview diff, and apply
chezmoi edit ~/.config/zsh/.zshrc
chezmoi diff
chezmoi apply

# Upgrade runtimes and CLI tools
mise upgrade
```

To use an existing local clone as the chezmoi source directory:

```sh
chezmoi init --source ~/repo/nepia0318/dotfiles --apply
```

## Machine-Local Overrides (Untracked)

- **Zsh**: `~/.config/zsh/local.zsh` (automatically sourced at the end of `.zshrc`)
- **Git**: `~/.config/git/local` (automatically included from `~/.gitconfig`, useful for work/org `includeIf` rules)

## Directory Structure

```text
.
├── .chezmoiroot                        # Points chezmoi source root to home/
├── README.md
└── home/
    ├── .chezmoi.toml.tmpl              # Initial setup prompts & WSL detection
    ├── .chezmoiignore                  # OS / WSL conditional ignores
    ├── .chezmoidata/packages.yaml      # Base apt packages
    ├── .chezmoiscripts/                # Idempotent setup scripts (run_once_ / run_onchange_)
    ├── dot_zshenv.tmpl                 # XDG_* & ZDOTDIR=~/.config/zsh
    ├── dot_gitconfig.tmpl              # Git config (WSL-aware)
    └── dot_config/
        ├── bat/
        ├── gh/
        ├── mise/config.toml
        ├── nvim/
        ├── sheldon/plugins.toml
        ├── starship.toml
        ├── superfile/
        └── zsh/
```
