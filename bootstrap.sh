#!/usr/bin/env bash

set -euo pipefail

# Install Xcode Command Line Tools if not already installed
if ! xcode-select -p &>/dev/null; then
  echo "Installing Xcode Command Line Tools..."
  xcode-select --install
  until xcode-select -p &>/dev/null; do
    sleep 5
  done
fi

# Install Homebrew if not already installed
if ! command -v brew &>/dev/null; then
  echo "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Install applications via Brewfile
if [[ -f ./Brewfile ]]; then
  # Homebrew refuses to load formulae from third-party taps until they are
  # explicitly trusted, so tap and trust every tap declared in the Brewfile.
  while read -r tap; do
    echo "Trusting tap $tap..."
    brew tap "$tap"
    brew trust --tap "$tap"
  done < <(sed -nE 's/^tap "([^"]+)".*/\1/p' ./Brewfile)

  echo "Installing applications from Brewfile..."
  brew bundle --file=./Brewfile
else
  echo "Warning: Brewfile not found in current directory"
fi

# Install Zap ZSH plugin manager
if [[ ! -d "${XDG_DATA_HOME:-$HOME/.local/share}/zap" ]]; then
  echo "Installing Zap ZSH plugin manager..."
  zsh <(curl -s https://raw.githubusercontent.com/zap-zsh/zap/master/install.zsh) --branch release-v1
  echo "Removing .zshrc so stow can manage it..."
  rm -f ~/.zshrc
fi

# Re-source Homebrew env just in case
eval "$(/opt/homebrew/bin/brew shellenv)"

# Use GNU Stow to symlink dotfiles
# echo "Setting up dotfiles with GNU Stow..."
# stow --target="$HOME" --dir=./dotfiles zsh vim nvim aerospace

mkdir -p "$HOME/.config"
cp ./dotfiles/tmux/tmux-sessionizer "$HOME/.config/tmux-sessionizer"
chmod +x "$HOME/.config/tmux-sessionizer"

# Symlink .tmux.conf so edits in the repo take effect directly
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ln -sf "$REPO_DIR/dotfiles/tmux/.tmux.conf" "$HOME/.tmux.conf"

# Install TPM (Tmux Plugin Manager)
if [[ ! -d "$HOME/.tmux/plugins/tpm" ]]; then
  echo "Installing TPM..."
  git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
fi

# Install the plugins declared in .tmux.conf
"$HOME/.tmux/plugins/tpm/bin/install_plugins" || echo "Warning: failed to install tmux plugins"

# SketchyBar desativado: substituído pela barra nativa do OmniWM
# # Symlink SketchyBar config so edits in the repo take effect directly
# SKETCHYBAR_CONFIG="$HOME/.config/sketchybar"
# if [[ -e "$SKETCHYBAR_CONFIG" && ! -L "$SKETCHYBAR_CONFIG" ]]; then
#   echo "Backing up existing SketchyBar config to $SKETCHYBAR_CONFIG.bak..."
#   rm -rf "$SKETCHYBAR_CONFIG.bak"
#   mv "$SKETCHYBAR_CONFIG" "$SKETCHYBAR_CONFIG.bak"
# fi
# ln -sfn "$REPO_DIR/dotfiles/sketchybar" "$SKETCHYBAR_CONFIG"

# # Start SketchyBar (or restart it to pick up the config)
# if command -v sketchybar &>/dev/null; then
#   brew services restart sketchybar || echo "Warning: failed to start sketchybar"
# fi

# Symlink OmniWM config so edits in the repo take effect directly
OMNIWM_CONFIG="$HOME/.config/omniwm"
if [[ -e "$OMNIWM_CONFIG" && ! -L "$OMNIWM_CONFIG" ]]; then
  echo "Backing up existing OmniWM config to $OMNIWM_CONFIG.bak..."
  rm -rf "$OMNIWM_CONFIG.bak"
  mv "$OMNIWM_CONFIG" "$OMNIWM_CONFIG.bak"
fi
ln -sfn "$REPO_DIR/dotfiles/omniwm/.config/omniwm" "$OMNIWM_CONFIG"

#cp ./dotfiles/tmux/.tmux-cht.sh $HOME/.tmux-cht.sh
#cp ./dotfiles/tmux/.tmux-cht-languages $HOME/.tmux-cht-languages
#cp ./dotfiles/tmux/.tmux-cht-command $HOME/.tmux-cht-command


# Optionally restart the shell
exec zsh -l
