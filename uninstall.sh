#!/bin/bash

USER_NAME=$(whoami)
LABEL="com.$USER_NAME.eye-care-automation"
INSTALL_DIR="$HOME/.macos-eye-care-automation"
TARGET_DIR="$HOME/Library/LaunchAgents"
PLIST_PATH="$TARGET_DIR/$LABEL.plist"

echo "🗑️  Uninstalling Eye Care Automation..."

# Stop and remove the background service
if [ -f "$PLIST_PATH" ]; then
    launchctl unload "$PLIST_PATH" 2>/dev/null
    rm "$PLIST_PATH"
    echo "✅ Background service stopped and removed."
else
    echo "ℹ️  Service not found in LaunchAgents."
fi

# Remove installation directory and files
if [ -d "$INSTALL_DIR" ]; then
    rm -rf "$INSTALL_DIR"
    echo "✅ Installation files removed (~/.macos-eye-care-automation)."
fi

rm "$LABEL.plist" 2>/dev/null
rm "$HOME/$LABEL.plist" 2>/dev/null

echo "Done! Your system is clean."