# ============================================
# Aliases
# ============================================

# Modern replacements
alias ls='lsd --group-dirs first'
alias ll='lsd -la --group-dirs first'
alias lt='lsd --tree'
alias cat='bat --paging=never --style=plain'
alias cd='z'
alias top='btop'

# Git
alias g='git'
alias gs='git status'
alias lg='lazygit'

# Docker
alias lzd='lazydocker'

# Dotfiles management
alias cz='chezmoi'
alias czc='chezmoi cd'
alias cza='chezmoi apply'
alias czd='chezmoi diff'
