# slaydesk

Lightweight live desktop wallpaper utility built in **Rust** for **macOS** and **Windows**.

## macOS

### Requirements
```zsh
xcode-select --install
curl --proto '=https' --tlsv1.2 -sSf [https://sh.rustup.rs](https://sh.rustup.rs) | sh
```

### Setup & Run
```zsh
git clone [https://github.com/asuryaps/slaydesk.git](https://github.com/asuryaps/slaydesk.git)
cd slaydesk
cargo build --release

# Set wallpaper
./target/release/slaydesk set "/path/to/wallpaper.mp4"

# Open
./target/release/slaydesk wallpaper &

# Quit
pkill -f slaydesk

# Restart
pkill -f slaydesk; ./target/release/slaydesk wallpaper &
```

## Windows

> Open a **normal PowerShell** window (NOT Run as Administrator). Even if it opens in `System32`, the `cd ~` command below moves you to your user folder first.

### Requirements
Run these in PowerShell, then **close and reopen PowerShell**:
```powershell
cd ~
winget install Microsoft.VisualStudio.2022.BuildTools --override "--quiet --wait --norestart --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"
winget install Microsoft.VCRedist.2015+.x64
winget install Microsoft.VCRedist.2015+.x86
winget install Rustlang.Rustup
```

### Setup & Run (PowerShell)
```powershell
cd ~
git clone [https://github.com/asuryaps/slaydesk.git](https://github.com/asuryaps/slaydesk.git)
cd slaydesk
cargo build --release

# Set wallpaper
.\target\release\slaydesk.exe set "C:\path\to\wallpaper.mp4"

# Open
Start-Process .\target\release\slaydesk.exe -ArgumentList "wallpaper"

# Quit
Stop-Process -Name slaydesk -Force

# Restart
Stop-Process -Name slaydesk -Force -ErrorAction SilentlyContinue; Start-Process .\target\release\slaydesk.exe -ArgumentList "wallpaper"
```
