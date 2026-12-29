#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "==> Installing Xcode Command Line Tools (if needed)..."
if ! xcode-select -p &> /dev/null; then
  xcode-select --install
  echo "Please complete the Xcode CLI tools installation, then re-run this script."
  exit 1
fi

echo "==> Installing Homebrew (if needed)..."
if ! command -v brew &> /dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -x /usr/local/bin/brew ]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

echo "==> Installing dependencies..."
brew bundle --file="$SCRIPT_DIR/Brewfile"

echo "==> Setting up dotfiles..."
echo "Cleaning up old symlinks..."
rm -f ~/.zshrc ~/.fzf.zsh ~/.gitconfig ~/.gemrc ~/.hushlogin
rm -f ~/.config/starship.toml
rm -rf ~/.config/git
echo "Stowing dotfiles..."
cd "$SCRIPT_DIR/packages" && stow --verbose --target="$HOME" --restow */

echo "==> Configuring the Rex quick terminal..."
defaults write com.superlogical.rex Workspace.quickTerminalPin -string top
defaults write com.superlogical.rex Workspace.quickTerminalPinHeightPercent -int 45

echo "==> Setting up FZF..."
"$(brew --prefix)"/opt/fzf/install --key-bindings --completion --no-update-rc

echo "==> Configuring VS Code & Cursor..."
for app_dir in "Code" "Cursor"; do
  USER_DIR="$HOME/Library/Application Support/$app_dir/User"
  mkdir -p "$USER_DIR"
  for file in settings.json extensions.json; do
    target="$USER_DIR/$file"
    if [ -L "$target" ] && [ ! -e "$target" ]; then
      rm "$target"
    fi
    if [ ! -f "$target" ]; then
      cp "$SCRIPT_DIR/apps/vscode/$file" "$target"
      echo "  [$app_dir] Copied $file"
    else
      echo "  [$app_dir] Skipped $file (already exists)"
    fi
  done
done

echo "==> Configuring Raycast scripts..."
chmod +x "$SCRIPT_DIR"/apps/raycast/scripts/*.sh

echo ""
echo "Done! Next steps:"
echo "  1. Create ~/.gitconfig.local with your name/email"
echo "  2. Create ~/.zshrc.local for machine-specific config"
echo "  3. Restart your terminal"
echo "  4. In Rex, reload the config and run 'Apply Warp Dark' from the command palette (Cmd+Shift+P)"
echo "  5. Add $SCRIPT_DIR/apps/raycast/scripts as a Raycast script directory"
echo "     (Raycast Settings > Extensions > Script Commands)"
