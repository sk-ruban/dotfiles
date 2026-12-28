#!/bin/bash

# Dotfiles Installation Script
# Run with: ./install.sh

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Get the directory where this script is located
DOTFILES_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"

print_status "Starting dotfiles installation from: $DOTFILES_DIR"

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    print_error "This script is designed for macOS only"
    exit 1
fi

# Install Homebrew if not present
if ! command -v brew &> /dev/null; then
    print_status "Installing Homebrew..."
    # Download first so a curl failure is not masked by an empty bash succeeding
    brew_installer="$(mktemp)"
    # Fatal, unlike the installs below: the apps and command-line tools all come from Homebrew
    if ! curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh -o "$brew_installer" \
        || ! /bin/bash "$brew_installer"; then
        rm -f "$brew_installer"
        print_error "Homebrew install failed. Check the output above, then re-run install.sh."
        exit 1
    fi
    rm -f "$brew_installer"

    # Add Homebrew to PATH for M1/M2 Macs
    if [[ $(uname -m) == "arm64" ]]; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
    print_success "Homebrew installed"
else
    print_success "Homebrew already installed"
fi

# Non-fatal: mas entries fail when not signed into the App Store, and set -e would abort the install
print_status "Installing packages from Brewfile..."
if brew bundle --file="$DOTFILES_DIR/homebrew/Brewfile"; then
    print_success "Brewfile packages installed"
else
    print_warning "Some Brewfile entries failed. Check the output above."
    print_status "App Store apps need you signed into the App Store"
fi

# Install Python via uv
if command -v uv &> /dev/null; then
    print_status "Installing Python via uv..."
    if uv python install --default; then
        print_success "Python installed"
    else
        print_warning "Python install failed. Re-run install.sh to retry."
    fi
else
    print_warning "uv not found, skipping Python install"
fi

# Install Oh My Zsh if not present
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    print_status "Installing Oh My Zsh..."
    # Download first so a curl failure is not masked by an empty sh succeeding
    omz_installer="$(mktemp)"
    if curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh -o "$omz_installer" \
        && sh "$omz_installer" --unattended --keep-zshrc; then
        print_success "Oh My Zsh installed"
    else
        print_warning "Oh My Zsh install failed. Re-run install.sh to retry."
    fi
    rm -f "$omz_installer"
else
    print_success "Oh My Zsh already installed"
fi

# Create symlinks for config files
print_status "Creating symlinks for config files..."

# Create .config directory if it doesn't exist
mkdir -p "$HOME/.config"

# Function to create symlink with backup
create_symlink() {
    local source="$1"
    local target="$2"

    if [ -e "$target" ] && [ ! -L "$target" ]; then
        print_warning "Backing up existing $target to $target.backup"
        mv "$target" "$target.backup"
    fi

    ln -sfn "$source" "$target"
    print_success "Linked $source -> $target"
}

# Symlink dotfiles
create_symlink "$DOTFILES_DIR/zsh/zshrc" "$HOME/.zshrc"
create_symlink "$DOTFILES_DIR/git/gitconfig" "$HOME/.gitconfig"

# Symlink config directories
create_symlink "$DOTFILES_DIR/starship/starship.toml" "$HOME/.config/starship.toml"
create_symlink "$DOTFILES_DIR/zed" "$HOME/.config/zed"
create_symlink "$DOTFILES_DIR/rex" "$HOME/.config/rex"
create_symlink "$DOTFILES_DIR/helix" "$HOME/.config/helix"

mkdir -p "$HOME/.config/raycast"
create_symlink "$DOTFILES_DIR/raycast/scripts" "$HOME/.config/raycast/scripts"

mkdir -p "$HOME/.claude"
create_symlink "$DOTFILES_DIR/claude/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
create_symlink "$DOTFILES_DIR/claude/commands" "$HOME/.claude/commands"
create_symlink "$DOTFILES_DIR/claude/rules" "$HOME/.claude/rules"
create_symlink "$DOTFILES_DIR/claude/cship.toml" "$HOME/.claude/cship.toml"
create_symlink "$DOTFILES_DIR/claude/cship-starship.toml" "$HOME/.claude/cship-starship.toml"

# Merged, not symlinked: the live file also holds credentials and app-managed hooks
claude_settings="$HOME/.claude/settings.json"
if [ ! -s "$claude_settings" ]; then
    (umask 077 && echo '{}' > "$claude_settings")
fi
if merged_settings="$(jq -s '.[0] * .[1]' "$claude_settings" "$DOTFILES_DIR/claude/settings.json")"; then
    printf '%s\n' "$merged_settings" > "$claude_settings"
    print_success "Merged Claude settings into $claude_settings"
else
    print_warning "Could not merge Claude settings. Check that $claude_settings is valid JSON."
fi

mkdir -p "$HOME/.codex"
create_symlink "$DOTFILES_DIR/codex/AGENTS.md" "$HOME/.codex/AGENTS.md"

# Install Claude Code
if ! command -v claude &> /dev/null && [ ! -x "$HOME/.local/bin/claude" ]; then
    print_status "Installing Claude Code..."
    # Download first so a curl failure is not masked by an empty bash succeeding
    claude_installer="$(mktemp)"
    if curl -fsSL https://claude.ai/install.sh -o "$claude_installer" && bash "$claude_installer"; then
        print_success "Claude Code installed"
    else
        print_warning "Claude Code install failed. Re-run install.sh or install it manually later."
    fi
    rm -f "$claude_installer"
else
    print_success "Claude Code already installed"
fi

# Install Claude Code plugins and the TypeScript language server.
# TypeScript 7 has no tsserver, which typescript-language-server needs, so stay on 6.
print_status "Installing Claude Code plugins..."
if PATH="$HOME/.local/bin:$PATH" claude plugin marketplace add anthropics/claude-plugins-official \
    && PATH="$HOME/.local/bin:$PATH" claude plugin install swift-lsp@claude-plugins-official \
    && PATH="$HOME/.local/bin:$PATH" claude plugin install typescript-lsp@claude-plugins-official \
    && npm install -g --ignore-scripts typescript-language-server typescript@6; then
    print_success "Claude Code plugins installed"
else
    print_warning "Claude Code plugin setup failed. Re-run install.sh to retry."
fi

# Install cship (Claude Code statusline renderer)
if [ ! -x "$HOME/.local/bin/cship" ]; then
    print_status "Installing cship..."
    case "$(uname -m)" in
        arm64)  CSHIP_TARGET="aarch64-apple-darwin" ;;
        x86_64) CSHIP_TARGET="x86_64-apple-darwin" ;;
        *)      print_error "Unsupported architecture: $(uname -m)"; exit 1 ;;
    esac
    mkdir -p "$HOME/.local/bin"
    if curl -fsSL "https://github.com/stephenleo/cship/releases/latest/download/cship-${CSHIP_TARGET}" \
        -o "$HOME/.local/bin/cship"; then
        chmod +x "$HOME/.local/bin/cship"
        print_success "cship installed"
    else
        rm -f "$HOME/.local/bin/cship"
        print_warning "cship download failed. Re-run install.sh to retry."
    fi
else
    print_success "cship already installed"
fi

print_success "Dotfiles installation complete!"
print_status "Please restart your terminal or run 'source ~/.zshrc' to load the new configuration"
