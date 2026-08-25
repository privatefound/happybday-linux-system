#!/usr/bin/env bash
# happybday uninstaller

set -e

# Colors
RED='\e[0;31m'
GREEN='\e[0;32m'
YELLOW='\e[1;33m'
CYAN='\e[0;36m'
NC='\e[0m'

info()    { printf "${CYAN}[INFO]${NC} %s\n" "$1"; }
success() { printf "${GREEN}[OK]${NC} %s\n" "$1"; }
warn()    { printf "${YELLOW}[WARN]${NC} %s\n" "$1"; }

RC_FILES=(
    "$HOME/.bashrc"
    "$HOME/.bash_profile"
    "$HOME/.zshrc"
)

uninstall() {
    printf "${CYAN}"
    cat << 'EOF'
    ╔═══════════════════════════════════════╗
    ║    🎂 HappyBday System Uninstaller    ║
    ╚═══════════════════════════════════════╝
EOF
    printf "${NC}\n"
    
    local found=0
    
    for rc_file in "${RC_FILES[@]}"; do
        if [[ -f "$rc_file" ]] && grep -q "HappyBday System" "$rc_file"; then
            found=1
            info "Found in: $rc_file"
            
            # Remove the lines
            sed -i '/# HappyBday System/d' "$rc_file"
            sed -i '/happybday\.sh/d' "$rc_file"
            
            # Clean empty lines at end
            sed -i -e :a -e '/^\n*$/{$d;N;ba' -e '}' "$rc_file" 2>/dev/null || true
            
            success "Removed from $rc_file"
        fi
    done
    
    if [[ $found -eq 0 ]]; then
        warn "HappyBday not found in any shell config"
    else
        echo ""
        success "Uninstallation complete!"
        info "Restart your shell to apply changes"
    fi
}

uninstall
