#!/usr/bin/env bash

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

log_info() {
    echo "[INFO] $*"
}

log_error() {
    echo "[ERROR] $*" >&2
}

log_warn() {
    echo "[WARN] $*" >&2
}

check_command() {
    command -v "$1" &>/dev/null
}

install_ansible() {
    if check_command ansible; then
        log_info "Ansible already installed: $(ansible --version | head -n1)"
        return 0
    fi

    log_info "Installing Ansible via pip..."

    if ! check_command pip; then
        log_info "pip not found, installing..."
        if check_command python3; then
            curl -sS https://bootstrap.pypa.io/get-pip.py | python3
        elif check_command python; then
            curl -sS https://bootstrap.pypa.io/get-pip.py | python
        else
            log_error "Python not found. Please install Python first."
            return 1
        fi
    fi

    pip install ansible

    if check_command ansible; then
        log_info "Ansible installed successfully"
    else
        log_error "Failed to install Ansible"
        return 1
    fi
}

install_chezmoi() {
    if check_command chezmoi; then
        log_info "chezmoi already installed: $(chezmoi --version)"
        return 0
    fi

    log_info "Installing chezmoi..."

    if check_command curl; then
        sh -c "$(curl -fsSL https://get.chezmoi.io)"
    elif check_command wget; then
        sh -c "$(wget -qO- https://get.chezmoi.io)"
    else
        log_error "Neither curl nor wget found. Cannot install chezmoi."
        return 1
    fi

    if check_command chezmoi; then
        log_info "chezmoi installed successfully"
    else
        log_error "Failed to install chezmoi"
        return 1
    fi
}

run_ansible() {
    local tags="${1:-bootstrap}"

    log_info "Running Ansible playbook with tags: $tags"

    cd "$SCRIPT_DIR"
    ansible-playbook -i ansible/inventory.ini ansible/playbook.yml --tags="$tags"
}

check_sudo() {
    if sudo -n true 2>/dev/null; then
        log_info "sudo available without password"
        return 0
    fi
    log_warn "sudo requires password - some tasks may fail."
    log_warn "For full automation, configure passwordless sudo:"
    log_warn "  sudo visudo"
    log_warn "  Add: $(whoami) ALL=(ALL) NOPASSWD: ALL"
    return 0
}

main() {
    local ansible_tags="${1:-bootstrap}"

    log_info "Starting dotfiles bootstrap..."

    install_ansible || exit 1
    install_chezmoi || exit 1

    check_sudo

    run_ansible "$ansible_tags"

    log_info "Bootstrap complete!"
}

main "$@"
