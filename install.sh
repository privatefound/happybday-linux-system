#!/usr/bin/env bash
# happybday installer - supports bash and zsh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPT_NAME="happybday.sh"
SCRIPT_PATH="$SCRIPT_DIR/$SCRIPT_NAME"

# Colors
RED='\e[0;31m'
GREEN='\e[0;32m'
YELLOW='\e[1;33m'
CYAN='\e[0;36m'
NC='\e[0m'

print_banner() {
    printf "${CYAN}"
    cat << 'EOF'
    ╔═══════════════════════════════════════╗
    ║     🎂 HappyBday System Installer     ║
    ║   Linux Birthday Cake Celebration     ║
    ╚═══════════════════════════════════════╝
EOF
    printf "${NC}\n"
}

info()    { printf "${CYAN}[INFO]${NC} %s\n" "$1"; }
success() { printf "${GREEN}[OK]${NC} %s\n" "$1"; }
warn()    { printf "${YELLOW}[WARN]${NC} %s\n" "$1"; }
error()   { printf "${RED}[ERROR]${NC} %s\n" "$1" >&2; }

detect_shells() {
    SHELLS=()
    
    # Check for bash
    if [[ -f "$HOME/.bashrc" ]]; then
        SHELLS+=("bash:$HOME/.bashrc")
    elif [[ -f "$HOME/.bash_profile" ]]; then
        SHELLS+=("bash:$HOME/.bash_profile")
    fi
    
    # Check for zsh
    if [[ -f "$HOME/.zshrc" ]]; then
        SHELLS+=("zsh:$HOME/.zshrc")
    fi
    
    if [[ ${#SHELLS[@]} -eq 0 ]]; then
        error "No supported shell config found (.bashrc, .bash_profile, .zshrc)"
        exit 1
    fi
}

get_source_line() {
    echo "# HappyBday System - Linux Birthday Celebration"
    echo "[[ -f \"$SCRIPT_PATH\" ]] && source \"$SCRIPT_PATH\""
}

is_installed() {
    local rc_file="$1"
    grep -q "HappyBday System" "$rc_file" 2>/dev/null
}

install_to_rc() {
    local shell_name="$1"
    local rc_file="$2"
    
    if is_installed "$rc_file"; then
        warn "$shell_name: Already installed in $rc_file"
        return 0
    fi
    
    # Backup
    cp "$rc_file" "${rc_file}.happybday.bak"
    
    # Append source line
    {
        echo ""
        get_source_line
    } >> "$rc_file"
    
    success "$shell_name: Installed to $rc_file"
}

install() {
    print_banner
    
    if [[ ! -f "$SCRIPT_PATH" ]]; then
        error "Script not found: $SCRIPT_PATH"
        exit 1
    fi
    
    chmod +x "$SCRIPT_PATH"
    
    detect_shells
    
    info "Detected shells:"
    for entry in "${SHELLS[@]}"; do
        shell_name="${entry%%:*}"
        rc_file="${entry#*:}"
        printf "  • %s (%s)\n" "$shell_name" "$rc_file"
    done
    echo ""
    
    read -p "Install for all detected shells? [Y/n] " -n 1 -r
    echo ""
    
    if [[ ! $REPLY =~ ^[Nn]$ ]]; then
        for entry in "${SHELLS[@]}"; do
            shell_name="${entry%%:*}"
            rc_file="${entry#*:}"
            install_to_rc "$shell_name" "$rc_file"
        done
        
        echo ""
        success "Installation complete!"
        echo ""
        info "Restart your shell or run:"
        for entry in "${SHELLS[@]}"; do
            rc_file="${entry#*:}"
            printf "  ${YELLOW}source %s${NC}\n" "$rc_file"
        done
        echo ""
        info "To test manually: happybday_show_cake 5"
    else
        warn "Installation cancelled"
    fi
}

install
