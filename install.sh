#!/bin/bash
set -e

SCRIPT_NAME="transfer.sh"
INSTALL_NAME="sendwin"
BIN_DIR="$HOME/.local/bin"

mkdir -p "$BIN_DIR"

cp "$SCRIPT_NAME" "$BIN_DIR/$INSTALL_NAME"
chmod +x "$BIN_DIR/$INSTALL_NAME"

if [[ ":$PATH:" != *":$BIN_DIR:"* ]]; then
    if ! grep -q '.local/bin' "$HOME/.bashrc"; then
        echo '' >> "$HOME/.bashrc"
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
    fi
    echo "Added $BIN_DIR to PATH in ~/.bashrc."
    echo "Run 'source ~/.bashrc' (or restart your terminal) to use '$INSTALL_NAME'."
else
    echo "Installation complete! You can now run '$INSTALL_NAME' from anywhere."
fi
