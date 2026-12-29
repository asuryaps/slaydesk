# slaydesk

Lightweight live desktop wallpaper utility built in **Rust** for **macOS** and **Windows**.

## Features
- Minimal, fast, native Rust binary
- Cross-platform config storage (`get` / `set`)
- Windows `WorkerW` desktop layer attachment (64-bit & 32-bit)
- macOS desktop playback support

## Prerequisites (Build from Source)

### macOS
```zsh
xcode-select --install
curl --proto '=https' --tlsv1.2 -sSf [https://sh.rustup.rs](https://sh.rustup.rs) | sh
```

### Windows (PowerShell)
```powershell
winget install Rustlang.Rustup
# Add 64-bit and/or 32-bit targets:
rustup target add x86_64-pc-windows-msvc
rustup target add i686-pc-windows-msvc
```

## macOS

### Build & Run
```zsh
cargo build --release
./target/release/slaydesk set "/path/to/wallpaper.mp4"
./target/release/slaydesk get
```

### Open, Restart & Quit
```zsh
# Open
./target/release/slaydesk wallpaper &

# Quit
pkill -f slaydesk

# Restart
pkill -f slaydesk; ./target/release/slaydesk wallpaper &
```

## Windows (64-bit)

### Build from Source (PowerShell)
```powershell
cargo build --release --target x86_64-pc-windows-msvc
```

### Run (PowerShell)
```powershell
.\target\x86_64-pc-windows-msvc\release\slaydesk.exe wallpaper
.\target\x86_64-pc-windows-msvc\release\slaydesk.exe set "C:\path\to\wallpaper.mp4"
.\target\x86_64-pc-windows-msvc\release\slaydesk.exe get
```

### Open, Restart & Quit (PowerShell)
```powershell
# Open
Start-Process .\target\x86_64-pc-windows-msvc\release\slaydesk.exe -ArgumentList "wallpaper"

# Quit
Stop-Process -Name slaydesk -Force

# Restart
Stop-Process -Name slaydesk -Force -ErrorAction SilentlyContinue; Start-Process .\target\x86_64-pc-windows-msvc\release\slaydesk.exe -ArgumentList "wallpaper"
```

## Windows (32-bit)

### Build from Source (PowerShell)
```powershell
cargo build --release --target i686-pc-windows-msvc
```

### Run (PowerShell)
```powershell
.\target\i686-pc-windows-msvc\release\slaydesk.exe wallpaper
.\target\i686-pc-windows-msvc\release\slaydesk.exe set "C:\path\to\wallpaper.mp4"
.\target\i686-pc-windows-msvc\release\slaydesk.exe get
```

### Open, Restart & Quit (PowerShell)
```powershell
# Open
Start-Process .\target\i686-pc-windows-msvc\release\slaydesk.exe -ArgumentList "wallpaper"

# Quit
Stop-Process -Name slaydesk -Force

# Restart
Stop-Process -Name slaydesk -Force -ErrorAction SilentlyContinue; Start-Process .\target\i686-pc-windows-msvc\release\slaydesk.exe -ArgumentList "wallpaper"
```
