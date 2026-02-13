# Justfile for dotfiles management
# https://github.com/casey/just

# Show this help message
@default:
    just --list --unsorted

# =============================================================================
# Bootstrap
# =============================================================================

# Full bootstrap (installs everything)
bootstrap *ARGS="bootstrap":
    ./bootstrap.sh {{ ARGS }}

# Install/update packages only
packages:
    ./bootstrap.sh packages

# Setup 1Password only
opassword:
    ./bootstrap.sh 1password

# Setup mise only
mise:
    ./bootstrap.sh mise

# Apply dotfiles via Ansible
dotfiles:
    ./bootstrap.sh dotfiles

# =============================================================================
# Chezmoi (Direct)
# =============================================================================

# Apply all dotfiles
apply:
    chezmoi apply

# Show pending changes
diff:
    chezmoi diff

# Apply changes (dry run)
dry-run:
    chezmoi apply -n

# Edit a tracked file (usage: just edit ~/.zshrc)
edit FILE:
    chezmoi edit {{ FILE }}

# CD to chezmoi source directory
cd:
    chezmoi cd

# Add a new file to chezmoi (usage: just add ~/.config/newfile)
add FILE:
    chezmoi add {{ FILE }}

# =============================================================================
# Ansible
# =============================================================================

# Run Ansible playbook with specific tags (usage: just ansible dotfiles)
ansible TAGS="bootstrap":
    ansible-playbook -i ansible/inventory.ini ansible/playbook.yml --tags={{ TAGS }}

# Run Ansible playbook with all tags
ansible-all:
    ansible-playbook -i ansible/inventory.ini ansible/playbook.yml

# Check Ansible playbook syntax
ansible-check:
    ansible-playbook -i ansible/inventory.ini ansible/playbook.yml --syntax-check

# Run Ansible in check mode (dry run)
ansible-check-mode:
    ansible-playbook -i ansible/inventory.ini ansible/playbook.yml --check --diff

# =============================================================================
# Mise
# =============================================================================

# Install/update all mise tools
mise-install:
    mise install

# Update mise itself and tools
mise-update:
    mise upgrade

# List installed mise tools
mise-list:
    mise list

# =============================================================================
# Development/Testing
# =============================================================================

# Show repository status
status:
    @echo "=== Git Status ==="
    git status --short
    @echo ""
    @echo "=== Chezmoi Diff ==="
    chezmoi diff

# Commit and push changes (usage: just commit "message")
commit MESSAGE:
    git add -A && git commit -m "{{ MESSAGE }}"

# Push changes to remote
push:
    git push

# Pull latest changes from remote
pull:
    git pull

# Full sync: pull, apply, commit if needed (manual commit message required)
sync:
    git pull
    chezmoi apply
    @echo "Review changes with 'just diff' and commit with 'just commit <msg>'"
