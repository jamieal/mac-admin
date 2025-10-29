#!/bin/zsh

# Script built by X
# Purpose: Fix a broken installation of iTerm2 when the app disappears after a macOS upgrade.
# This script removes any stale Homebrew cask references, refreshes Homebrew,
# and reinstalls iTerm2 cleanly.

# Exit the script immediately if any command fails.
set -e

# Step 1: Remove any old iTerm2 cask reference.
# Even if the app bundle is already gone, this clears Homebrew's record of it.
brew uninstall --cask --force iterm2 || true

# Step 2: Update Homebrew.
# Ensures we have the latest cask definitions and formula updates.
brew update --force --quiet

# Step 3: Upgrade installed packages.
# Keeps everything else up to date to avoid dependency issues.
brew upgrade

# Step 4: Run brew doctor.
# This checks for any problems in the Homebrew setup before reinstalling.
brew doctor

# Step 5: Reinstall iTerm2.
# Downloads and installs the latest notarized version of iTerm2.
brew install --cask iterm2

# Final message to confirm successful completion.
echo "iTerm2 reinstall complete."