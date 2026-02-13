# AGENTS.md - Dotfiles Repository

This is a chezmoi-managed dotfiles repository with Ansible for bootstrapping. It manages configuration files, shell scripts, and encrypted secrets for multiple machines.

## Repository Overview

```
./
├── bootstrap.sh              # Entry point (new machine setup)
├── README.md                # Documentation
├── ansible/
│   ├── inventory.ini        # Localhost inventory
│   ├── playbook.yml         # Main playbook with tags
│   └── roles/
│       ├── base/            # Package installation (pacman/apt/brew)
│       ├── 1password/      # 1Password CLI
│       ├── mise/           # Mise setup + tools
│       └── chezmoi/        # Dotfile application
├── chezmoi_scripts/
│   └── setup-mise.sh       # Standalone mise setup (optional)
├── dot_config/
│   ├── mise/config.toml    # Mise tool manager config
│   └── chezmoi/chezmoi.toml
├── dot_zshrc.tmpl          # Zsh configuration (template)
├── dot_aliases.zsh         # Shell aliases
└── dot_secrets.zsh.tmpl.enc.zst  # Encrypted secrets
```

## Build/Lint/Test Commands

This is a configuration repository. Use Ansible for infrastructure tasks and chezmoi for dotfiles.

### Bootstrap (New Machine)

```bash
# Full bootstrap (installs Ansible, chezmoi, packages, mise, dotfiles)
./bootstrap.sh

# Or run directly with ansible
ansible-playbook -i ansible/inventory.ini ansible/playbook.yml --tags=bootstrap
```

### Day-to-Day (Update Dotfiles)

```bash
# Via Ansible
ansible-playbook -i ansible/inventory.ini ansible/playbook.yml --tags=dotfiles

# Or directly via chezmoi
chezmoi apply
chezmoi diff
```

### Individual Tasks

```bash
# Only packages
./bootstrap.sh packages
# OR
ansible-playbook -i ansible/inventory.ini ansible/playbook.yml --tags=packages

# Only 1Password
./bootstrap.sh 1password

# Only mise
./bootstrap.sh mise
```

### Common Tasks

| Task | Command | Description |
|------|---------|-------------|
| Apply dotfiles | `chezmoi apply` | Apply all dotfiles |
| Diff changes | `chezmoi diff` | Show pending changes |
| Edit config | `chezmoi edit <file>` | Edit a dotfile |
| Interactive edit | `chezmoi cd` | cd to source directory |
| Update mise | `mise install` | Install/update tools |

### Git Workflow

```bash
# After making changes to dotfiles
chezmoi apply
chezmoi diff
git add -A && git commit -m "description"
git push
```

## Code Style Guidelines

### Shell Scripts

- Use `#!/usr/bin/env bash` shebang
- Use POSIX-compatible syntax when possible
- Use 4 spaces for indentation
- Use descriptive function names with `snake_case`
- Always quote variables: `"$variable"` not `$variable`
- Use `local` for function-scoped variables
- Use `command -v` to check for command existence
- Include error handling with `|| echo "message"` or `return 1`
- Use `main()` function as entry point

### Ansible Playbooks

- Use YAML format, 4 spaces indentation
- Use `import_role` for static includes
- Use tags for modular execution
- Use `become: yes` for privilege escalation
- Always set `connection: local` for localhost
- Use `changed_when: false` for idempotent commands
- Check command existence before running

Example task:
```yaml
- name: Check if tool is installed
  ansible.builtin.command:
    cmd: command -v mytool
  register: tool_check
  changed_when: false
  failed_when: false

- name: Install tool
  ansible.builtin.shell:
    cmd: curl -sSL https://example.com/install.sh | sh
  when: tool_check.rc != 0
```

### Configuration Files (dot_config/)

- Use TOML format
- 4 spaces indentation
- Group related settings with comments
- Use lowercase with hyphens for keys

### Template Files (`.tmpl`)

- Use Go text/template syntax: `{{ .variable }}`
- Prefix source files with `dot_` (becomes `.filename` on apply)
- Use `.enc.zst` for encrypted files

### Zsh Configuration

- Use descriptive comments with `====` separators
- Group: path → plugins → aliases → secrets

### Naming Conventions

| Type | Convention | Example |
|------|------------|---------|
| Scripts | `snake_case.sh` | `setup-mise.sh` |
| Ansible roles | `snake_case` | `base`, `1password` |
| Config files | `lowercase.toml` | `config.toml` |
| Functions | `snake_case` | `install_mise` |

### Secrets Management

- Never commit unencrypted secrets
- Use `.enc.zst` extension for encrypted files
- Use 1Password for sensitive data

## Working with This Repository

### Adding New Dotfiles

1. Create file with `dot_` prefix in repo root
2. Use `.tmpl` extension if template needed
3. Run `chezmoi add ~/.config/newfile` to track existing file

### Modifying Ansible

- Edit roles in `ansible/roles/`
- Test with: `ansible-playbook -i ansible/inventory.ini ansible/playbook.yml --tags=<tag>`

### Testing Changes

```bash
chezmoi diff
chezmoi apply -n   # dry run
chezmoi apply
```

## Environment

- OS: Arch, Debian/Ubuntu, macOS
- Shell: Zsh
- Tool Manager: Mise
- Prompt: Starship
- Terminal Multiplexer: Tmux
- Infrastructure: Ansible
