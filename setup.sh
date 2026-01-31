#!/bin/bash

USER_NAME=$(whoami)
INSTALL_DIR="$HOME/.macos-eye-care-automation"
LABEL="com.$USER_NAME.eye-care-automation"
PLIST_NAME="$LABEL.plist"
TARGET_DIR="$HOME/Library/LaunchAgents"
BASE_URL="https://raw.githubusercontent.com/MateuszCaputa/macos-eye-care-automation/main"

echo "🛠️  Initializing Eye Care Automation for: $USER_NAME"

# Ensure environment directories exist
mkdir -p "$INSTALL_DIR"
if [ ! -d "$TARGET_DIR" ]; then
    mkdir -p "$TARGET_DIR"
fi

# Deploy scripts: use local files if present, otherwise fetch from GitHub
for file in reminder.sh uninstall.sh; do
    if [ -f "./$file" ]; then
        cp "./$file" "$INSTALL_DIR/$file"
    else
        echo "📥 Downloading $file from GitHub..."
        curl -fsSL "$BASE_URL/$file" -o "$INSTALL_DIR/$file"
    fi
done

# Generate LaunchAgent configuration pointing to permanent install path
cat <<EOF > "$INSTALL_DIR/$PLIST_NAME"
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>$LABEL</string>
    <key>ProgramArguments</key>
    <array>
        <string>$INSTALL_DIR/reminder.sh</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
</dict>
</plist>
EOF

chmod 644 "$INSTALL_DIR/$PLIST_NAME"
chmod +x "$INSTALL_DIR/reminder.sh" "$INSTALL_DIR/uninstall.sh"

# Link configuration to System LaunchAgents
ln -sf "$INSTALL_DIR/$PLIST_NAME" "$TARGET_DIR/$PLIST_NAME"

echo "🚀 Loading background process..."
launchctl unload "$TARGET_DIR/$PLIST_NAME" 2>/dev/null
launchctl load "$TARGET_DIR/$PLIST_NAME"

echo "✅ Success! Files are installed in $INSTALL_DIR"