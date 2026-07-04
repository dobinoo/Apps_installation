#!/usr/bin/env zsh

#Checking for cargo installation
if  command -v cargo &> /dev/null 2>&1; then
    echo "\nCargo found skipping ..."
    sleep 2

else
    echo "\nCargo not found installing...\n"
    sudo apt install cargo
    sleep 2
fi

# Checking for pokeget
if command -v pokeget >/dev/null 2>&1; then
    echo "\npokeget is installed, skipping..."
    sleep 2
else
    echo "pokeget is NOT installed"
    echo "Installing package pokeget...\n"
    cargo install pokeget
    sleep 2
fi

# Checking for Cargo path exported
if ! grep -q "export PATH=\"$HOME/.cargo/bin:\$PATH\"" $HOME/.zshrc; then
    echo "\nChecking for export path"
    echo "String not found, exporting path\n"
    sleep 2

    # Exporting path to .zshrc
    echo "" >> $HOME/.zshrc
    echo "#Pokemons in shell" >> $HOME/.zshrc
    echo "export PATH=\"$HOME/.cargo/bin:\$PATH\"" >> "$HOME/.zshrc"

else
    echo "String found, skipping export path...\n"
    sleep 2
fi

#Setting pokeget
if grep -q "pokeget" $HOME/.zshrc; then
    echo "\nPokeget already set, skipping..."
else
    echo "Pokeget not set, setting pokeget ..."
    echo "pokeget \$((RANDOM % 151))" >> $HOME/.zshrc
    sleep 2
fi

echo "done."
