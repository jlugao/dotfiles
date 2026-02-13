#!/usr/bin/env bash

echo "========================================"
echo "Setting up mise-en-place..."
echo "========================================"

install_mise() {
    echo "[Mise] Installing mise-en-place..."
    
    if command -v mise &>/dev/null; then
        echo "[Mise] mise already installed: $(mise --version)"
        return 0
    fi
    
    if command -v curl &>/dev/null; then
        echo "[Mise] Installing via curl..."
        curl -sSL https://mise.run | sh
    elif command -v cargo &>/dev/null; then
        echo "[Mise] Installing via cargo..."
        cargo install mise
    else
        echo "[Mise] ERROR: Neither curl nor cargo found. Cannot install mise."
        return 1
    fi
    
    export PATH="$HOME/.local/bin:$PATH"
    if ! command -v mise &>/dev/null; then
        echo "[Mise] WARNING: mise not found in PATH after install. Add ~/.local/bin to PATH."
    fi
}

install_tools() {
    echo "[Mise] Installing all tools and runtimes..."
    
    if ! command -v mise &>/dev/null; then
        export PATH="$HOME/.local/bin:$PATH"
    fi
    
    if ! command -v mise &>/dev/null; then
        echo "[Mise] ERROR: mise command not available. Skipping installation."
        return 1
    fi
    
    mise install --quiet 2>/dev/null || mise install 2>/dev/null || {
        echo "[Mise] WARNING: Some tools may have failed to install."
        echo "[Mise] Run 'mise install' manually to see errors."
    }
    
    echo "[Mise] Installation complete!"
}

main() {
    install_mise
    
    install_tools
    
    echo "========================================"
    echo "Mise setup complete!"
    echo "========================================"
    echo ""
    echo "To use mise, add to your shell:"
    echo '  eval "$(mise activate zsh)"'
}

main "$@"
