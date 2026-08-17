#!/usr/bin/env zsh

# Checking for neofetch
if command -v neofetch >/dev/null 2>&1; then
    echo "\nneofetch is installed, skipping..."
    sleep 2
else
    echo "neofetch is NOT installed"
    echo "Installing package neofetch...\n"
    cargo install neofetch
    sleep 2
fi

#Setting neofetch
#no need for setting

echo "done."
