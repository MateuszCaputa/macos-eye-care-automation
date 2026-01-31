# 🌳 macOS Eye Care Automation

![License](https://img.shields.io/github/license/MateuszCaputa/macos-eye-care-automation)
![Stars](https://img.shields.io/github/stars/MateuszCaputa/macos-eye-care-automation)
![Maintained](https://img.shields.io/badge/Maintained%3F-yes-green.svg)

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

1. Clone the repository to your local machine.
2. Run the setup script from the project folder:

```bash
chmod +x setup.sh
./setup.sh
```

## 🔐 Permissions

On the first run, macOS MIGHT ask for permission for `bash` or `Terminal` to control `System Events`. This is required to display the interactive dialog boxes. Please click Allow.

## 🔴 Uninstallation

To stop the service and remove all related files, run the uninstaller:

```bash
chmod +x ~/.macos-eye-care-automation/uninstall.sh
~/.macos-eye-care-automation/uninstall.sh
```

## 🛠️ Configuration

The default reminder interval is set to 20 minutes (sleep 1200). To customize this:

1. Edit the sleep value at the top of your local `reminder.sh` file.
2. Run `./setup.sh` from the repository folder to sync the changes to your system.

_Note_: This updates the script in `~/.macos-eye-care-automation` and reloads the background service automatically.
