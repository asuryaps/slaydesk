# slaydesk

Lightweight live desktop wallpaper utility built in **Rust** for **macOS** and **Windows**.

## Features
- Minimal, fast, native Rust binary
- Cross-platform config storage (`get` / `set`)
- Windows `WorkerW` desktop layer attachment
- macOS desktop playback support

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

## Windows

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
