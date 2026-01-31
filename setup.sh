#!/bin/bash

# --- 1. Dynamic Variables ---
USER_NAME=$(whoami)
REPO_PATH=$(pwd)
LABEL="com.$USER_NAME.eye-care-automation"
PLIST_NAME="$LABEL.plist"
TARGET_DIR="$HOME/Library/LaunchAgents"

echo "🛠️  Initializing Eye Care Automation for: $USER_NAME"

# Ensure target directory exists
if [ ! -d "$TARGET_DIR" ]; then
    echo "📁 Creating missing LaunchAgents directory..."
    mkdir -p "$TARGET_DIR"
fi

# Generate LaunchAgent configuration
cat <<EOF > "$PLIST_NAME"
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>$LABEL</string>
    <key>ProgramArguments</key>
    <array>
        <string>$REPO_PATH/reminder.sh</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
</dict>
</plist>
EOF

chmod 644 "$PLIST_NAME"
chmod +x reminder.sh

echo "🔗 Linking automation to system..."
ln -sf "$REPO_PATH/$PLIST_NAME" "$TARGET_DIR/$PLIST_NAME"

echo "🚀 Loading background process..."
launchctl unload "$TARGET_DIR/$PLIST_NAME" 2>/dev/null
launchctl load "$TARGET_DIR/$PLIST_NAME"

echo "✅ Success! Reminders will start now and after every reboot."