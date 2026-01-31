#!/bin/bash

USER_NAME=$(whoami)
LABEL="com.$USER_NAME.eye-care-automation"
TARGET_DIR="$HOME/Library/LaunchAgents"
PLIST_PATH="$TARGET_DIR/$LABEL.plist"

echo "🗑️  Uninstalling Eye Care Automation..."

if [ -f "$PLIST_PATH" ]; then
    launchctl unload "$PLIST_PATH" 2>/dev/null
    rm "$PLIST_PATH"
    echo "✅ Background service stopped and removed."
else
    echo "ℹ️  Service not found. Nothing to remove."
fi

# Clean up local generated files
rm "$LABEL.plist" 2>/dev/null

echo "Done! Your system is clean."