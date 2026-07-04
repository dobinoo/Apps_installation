#!/usr/bin/env zsh

# Checking for fortune
if command -v fortune >/dev/null 2>&1; then
    echo "\nfortune is installed, skipping..."
    sleep 2
else
    echo "fortune is NOT installed"
    echo "Installing package fortune...\n"
    cargo install fortune
    sleep 2
fi

#Setting fortune
if grep -q "fortune" $HOME/.zshrc; then
    echo "\nfortune is already set, skipping..."
else
    echo "fortune not set, setting fortune ..."
    echo "" >> $HOME/.zshrc
    echo "#Fortune quote generator" >> $HOME/.zshrc
    echo "fortune" >> $HOME/.zshrc
    echo "echo \"\\n\"" >> $HOME/.zshrc
    sleep 2
fi

echo "done."
