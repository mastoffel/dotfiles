# My Dotfiles

My personal terminal configuration for macOS with zsh, Oh My Zsh, and Powerlevel10k.

## What's Included

- **zsh**: Shell configuration with Oh My Zsh and Powerlevel10k theme
- **git**: Git user configuration and settings
- **Plugins**:
  - git
  - zsh-syntax-highlighting
  - zsh-autosuggestions

## Prerequisites

Before installing these dotfiles, make sure you have:

1. **Homebrew** (macOS package manager)
   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

2. **Oh My Zsh**
   ```bash
   sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
   ```

3. **Powerlevel10k Theme**
   ```bash
   git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
   ```

4. **Zsh Plugins**
   ```bash
   # Syntax highlighting
   git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting

   # Autosuggestions
   git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
   ```

## Installation

1. **Clone this repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles
   cd ~/dotfiles
   ```

2. **Run the install script**
   ```bash
   ./install.sh
   ```

   The script will:
   - Create symlinks from your home directory to the dotfiles
   - Backup any existing configuration files to `~/.dotfiles_backup_TIMESTAMP`
   - Show you what was backed up and linked

3. **Restart your terminal or reload the configuration**
   ```bash
   source ~/.zshrc
   ```

## What the Install Script Does

The `install.sh` script safely creates symbolic links:

```
~/.zshrc      → ~/dotfiles/zsh/zshrc
~/.zprofile   → ~/dotfiles/zsh/zprofile
~/.p10k.zsh   → ~/dotfiles/zsh/p10k.zsh
~/.gitconfig  → ~/dotfiles/git/gitconfig
```

Any existing files are backed up before linking, so you never lose anything.

## Customization

After installation, you can customize your setup:

- Edit `~/dotfiles/zsh/zshrc` to add aliases or modify settings
- Edit `~/dotfiles/git/gitconfig` to update your git configuration
- Run `p10k configure` to customize your prompt appearance

Since these files are symlinked, changes are automatically tracked in the git repository.

## Updating

To update your dotfiles on this machine:

```bash
cd ~/dotfiles
git pull
```

## Directory Structure

```
dotfiles/
├── zsh/
│   ├── zshrc          # Main zsh configuration
│   ├── zprofile       # Environment setup (Homebrew, PATH)
│   └── p10k.zsh       # Powerlevel10k theme config
├── git/
│   └── gitconfig      # Git configuration
├── scripts/
│   └── (future scripts)
├── install.sh         # Installation script
└── README.md          # This file
```

## License

Feel free to use and modify as you like.
