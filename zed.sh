#!/usr/bin/env zsh

# Checking for ZED
if command -v zed >/dev/null 2>&1; then
    echo "\nZED is installed, skipping..."
    sleep 2
else
    echo "ZED is NOT installed"
    echo "Installing package ZED...\n"
    curl https://zed.dev/install.sh | sh
    sleep 2
fi

#Setting ZED
#no need for setting

echo "done."
