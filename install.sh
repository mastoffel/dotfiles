#!/bin/bash

#######################################
# Dotfiles Installation Script
# Safely creates symlinks with backups
#######################################

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Get the dotfiles directory
DOTFILES_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
BACKUP_DIR="$HOME/.dotfiles_backup_$(date +%Y%m%d_%H%M%S)"

echo -e "${BLUE}==================================${NC}"
echo -e "${BLUE}  Dotfiles Installation Script${NC}"
echo -e "${BLUE}==================================${NC}"
echo ""
echo "Dotfiles directory: $DOTFILES_DIR"
echo ""

# Function to create symlink with backup
create_symlink() {
    local source=$1
    local target=$2
    local name=$3

    # Check if source file exists
    if [ ! -f "$source" ]; then
        echo -e "${RED}✗${NC} Source file not found: $source"
        return 1
    fi

    # If target already exists
    if [ -e "$target" ] || [ -L "$target" ]; then
        # If it's already the correct symlink, skip
        if [ -L "$target" ] && [ "$(readlink "$target")" = "$source" ]; then
            echo -e "${GREEN}✓${NC} $name (already linked)"
            return 0
        fi

        # Create backup directory if needed
        if [ ! -d "$BACKUP_DIR" ]; then
            mkdir -p "$BACKUP_DIR"
            echo -e "${YELLOW}Created backup directory: $BACKUP_DIR${NC}"
            echo ""
        fi

        # Backup existing file
        echo -e "${YELLOW}→${NC} Backing up existing $name"
        mv "$target" "$BACKUP_DIR/$(basename "$target")"
    fi

    # Create symlink
    ln -s "$source" "$target"
    echo -e "${GREEN}✓${NC} Linked $name"
}

echo "Creating symlinks..."
echo ""

# Zsh configurations
create_symlink "$DOTFILES_DIR/zsh/zshrc" "$HOME/.zshrc" ".zshrc"
create_symlink "$DOTFILES_DIR/zsh/zprofile" "$HOME/.zprofile" ".zprofile"
create_symlink "$DOTFILES_DIR/zsh/p10k.zsh" "$HOME/.p10k.zsh" ".p10k.zsh"

# Git configuration
create_symlink "$DOTFILES_DIR/git/gitconfig" "$HOME/.gitconfig" ".gitconfig"

echo ""
echo -e "${GREEN}==================================${NC}"
echo -e "${GREEN}  Installation Complete!${NC}"
echo -e "${GREEN}==================================${NC}"
echo ""

if [ -d "$BACKUP_DIR" ]; then
    echo -e "${YELLOW}Backed up files are in:${NC}"
    echo "$BACKUP_DIR"
    echo ""
fi

echo -e "${BLUE}Next steps:${NC}"
echo "1. Restart your terminal or run: source ~/.zshrc"
echo "2. Check that everything works as expected"
echo "3. If you had custom settings in backup files, merge them manually"
echo ""
