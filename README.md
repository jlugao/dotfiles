# Dotfiles

Managed by [chezmoi](https://www.chezmoi.io/) with Ansible for bootstrapping.

## Getting Started (New Machine)

### Prerequisites

1. Clone this repository to `~/.local/share/chezmoi`:
   ```bash
   git clone git@github.com:jlugao/dotfiles.git ~/.local/share/chezmoi
   ```

2. Run the bootstrap script:
   ```bash
   cd ~/.local/share/chezmoi
   ./bootstrap.sh
   ```

This will:
- Install Ansible (via pip)
- Install chezmoi
- Run the full setup playbook (packages, 1Password, mise, dotfiles)

### Requirements

- Python 3 (for Ansible)
- `curl` or `wget` (for installing chezmoi)

## Usage

### Full Bootstrap (First Time)
```bash
./bootstrap.sh
# OR
ansible-playbook -i ansible/inventory.ini ansible/playbook.yml --tags=bootstrap
```

### Day-to-Day (Update Dotfiles Only)
```bash
# Option 1: Use Ansible tag
ansible-playbook -i ansible/inventory.ini ansible/playbook.yml --tags=dotfiles

# Option 2: Direct chezmoi
chezmoi apply
```

### Individual Tasks

| Command | Description |
|---------|-------------|
| `./bootstrap.sh packages` | Install base packages only |
| `./bootstrap.sh 1password` | Install 1Password CLI only |
| `./bootstrap.sh mise` | Setup mise tools only |
| `./bootstrap.sh dotfiles` | Apply dotfiles only |

### Manual Commands

```bash
# Preview changes
chezmoi diff

# Apply changes
chezmoi apply

# Edit a dotfile
chezmoi edit ~/.zshrc

# Interactive editing
chezmoi cd
```

## Structure

```
./
├── bootstrap.sh              # Entry point for new machines
├── ansible/
│   ├── inventory.ini        # Localhost inventory
│   ├── playbook.yml         # Main playbook
│   └── roles/
│       ├── base/            # Package installation
│       ├── 1password/       # 1Password CLI
│       ├── mise/            # Mise setup
│       └── chezmoi/         # Dotfile application
├── chezmoi_scripts/
│   └── setup-mise.sh        # Standalone mise setup
├── dot_config/
│   ├── mise/config.toml     # Mise configuration
│   └── chezmoi/chezmoi.toml # Chezmoi config
├── dot_zshrc.tmpl           # Zsh configuration
├── dot_aliases.zsh          # Shell aliases
└── dot_secrets.zsh.tmpl.enc.zst  # Encrypted secrets
```

## Supported Operating Systems

- Arch Linux (and derivatives)
- Debian / Ubuntu
- macOS

## Tools Installed

### Base Packages
- git, curl, wget, unzip, zsh, tmux, python3

### CLI Tools (via mise)
- fzf, fd, ripgrep, lsd, bat, zoxide, delta
- starship, lazygit, lazydocker, atuin
- duf, dust, fastfetch, ghq, yazi

### Runtimes (via mise)
- Python 3.13
- Node.js LTS
- Rust
- Go
