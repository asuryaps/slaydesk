# slaydesk

Lightweight, open-source macOS live wallpaper engine built with Rust & native Swift/AVFoundation.

## Features

- **Native macOS Menu Bar App:** Control your wallpaper from the menu bar (`▣` / `▢`).
- **Multi-Display Support:** Automatically renders across all connected screens.
- **Smooth Looping:** Plays `.mp4` and `.mov` videos muted and seamlessly looped behind desktop icons.
- **Auto-Sync Lock Screen Frame:** Automatically extracts a frame from the active video and sets it as the macOS desktop/lock screen wallpaper (`~/.config/slaydesk/lockscreen.jpg`).
- **Persistent State:** Remembers your selected wallpaper using `slaydesk-core`.

## Prerequisites & Setup

1. **Install Xcode Command Line Tools** (provides `swiftc` and `git`):
   ```bash
   xcode-select --install
   ```

2. **Install Rust & Cargo** (if not already installed):
   ```bash
   curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
   source "$HOME/.cargo/env"
   ```

3. **Verify installations:**
   ```bash
   cargo --version && swiftc --version
   ```

## Build & Run

1. **Clone the repository:**
   ```bash
   git clone https://github.com/asuryaps/slaydesk.git
   cd slaydesk
   ```

2. **Make the build script executable and build the app:**
   ```bash
   chmod +x slaydesk.sh
   ./slaydesk.sh
   ```

3. **Launch `slaydesk.app`:**
   ```bash
   open slaydesk.app
   ```

## Update & Restart

To pull the latest changes, rebuild, and restart `slaydesk`:

```bash
pkill slaydesk; cd ~/slaydesk && git pull && ./slaydesk.sh && open slaydesk.app
```

## Usage

Once launched, click the `▣` icon in the macOS menu bar to:

- **Choose Video... (`⌘O`)** – Select an `.mp4` or `.mov` file to set as your live wallpaper (also auto-syncs the lock screen frame).
- **Pause / Resume (`⌘P`)** – Toggle playback.
- **Stop Wallpaper (`⌘S`)** – Clear the active wallpaper.
- **Quit slaydesk (`⌘Q`)** – Stop playback and exit the app.
