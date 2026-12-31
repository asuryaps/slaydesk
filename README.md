# slaydesk

Lightweight live desktop wallpaper utility for **macOS** and **Windows**.

## macOS

### Dependencies
```zsh
xcode-select --install
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```

### Install & Build
```zsh
git clone https://github.com/asuryaps/slaydesk
cd slaydesk
cargo build --release
bash install.sh
```

### Commands
```zsh
# Open
open slaydesk.app

# Quit
pkill -f slaydesk

# Restart
pkill -f slaydesk; open slaydesk.app
```

## Windows
Download `slaydesk-windows-x64.exe` (or `slaydesk-windows-x86.exe`) and `slaydesk.bat` into the same folder from Releases, then double-click `slaydesk.bat` or run in PowerShell:

```powershell
# Set wallpaper
.\slaydesk-windows-x64.exe set "C:\path\to\video.mp4"

# Show saved wallpaper
.\slaydesk-windows-x64.exe get

# Open / Start
.\slaydesk-windows-x64.exe wallpaper

# Quit
Stop-Process -Name slaydesk-windows-x64,mpv -Force -ErrorAction SilentlyContinue

# Restart
Stop-Process -Name slaydesk-windows-x64,mpv -Force -ErrorAction SilentlyContinue; .\slaydesk-windows-x64.exe wallpaper
```

> Note: `slaydesk.bat` automatically checks for `mpv` and installs it via `winget` if missing.
