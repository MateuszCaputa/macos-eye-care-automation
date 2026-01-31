# 🌳 macOS Eye Care Automation

A lightweight, background-persistent utility for macOS to help prevent eye strain. Following the 20-20-20 rule: Every **20 minutes**, the system reminds you to look at something **20 feet away** for **20 seconds**.

## ✨ Features

- **Interactive Countdown**: A live-updating timer window (via loop) with a "Dismiss" option.
- **Smart Logic**: The "Break Over" message only appears if you actually finish the 20-second break.
- **Native macOS Integration**: Uses `launchd` to ensure the script starts automatically at login.
- **Zero Configuration**: Dynamically configures itself to your specific macOS user path.

## 🚀 Installation

### Option 1: One-Line Install (Recommended)

Paste this into your terminal:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/MateuszCaputa/macos-eye-care-automation/main/setup.sh)"
```

### Option 2: Manual Install

1. Clone the repository.
2. Run the setup script:

```bash
chmod +x setup.sh
./setup.sh
```

## 🔐 Permissions

On the first run, macOS MIGHT ask for permission for "bash" or "Terminal" to control "System Events". This is required to display the interactive dialog boxes. Please click Allow.

## 🔴 Uninstallation

To stop the service and remove all related files:

```bash
chmod +x uninstall.sh
./uninstall.sh
```

## 🛠️ Configuration

The default is set to 20 minutes (sleep 1200). To change this, edit the sleep value at the top of reminder.sh and run ./setup.sh again to apply changes.
