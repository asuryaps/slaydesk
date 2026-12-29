# slaydesk

Lightweight live desktop wallpaper utility built in **Rust** for **macOS** and **Windows**.

## Features
- Minimal, fast, native Rust binary
- Cross-platform config storage (`get` / `set`) so your last wallpaper persists after reboot
- Windows `WorkerW` desktop layer attachment (64-bit & 32-bit)
- macOS desktop playback support

---

## macOS

### Step 1: Prerequisites
Open **Terminal** and install Xcode Command Line Tools and Rust:
```zsh
xcode-select --install
curl --proto '=https' --tlsv1.2 -sSf [https://sh.rustup.rs](https://sh.rustup.rs) | sh
```
Restart Terminal, then verify:
```zsh
rustc --version && cargo --version
```

### Step 2: Build & Run
```zsh
cargo build --release
./target/release/slaydesk set "/path/to/wallpaper.mp4"
./target/release/slaydesk get
```

### Step 3: Open, Restart & Quit
```zsh
# Open
./target/release/slaydesk wallpaper &

# Quit
pkill -f slaydesk

# Restart
pkill -f slaydesk; ./target/release/slaydesk wallpaper &
```

---

## Windows (64-bit & 32-bit)

> **Important:** Open a **normal PowerShell** window (NOT Run as Administrator). Make sure your prompt shows `C:\Users\<YourName>>` and **not** `C:\Windows\System32>`.

### Step 1: Prerequisites
Install all required tools in order to avoid `link.exe not found` and `VCRUNTIME140.dll` errors:
```powershell
# 1. Microsoft C++ Build Tools (fixes missing link.exe linker error)
winget install Microsoft.VisualStudio.2022.BuildTools --override "--quiet --wait --norestart --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"

# 2. Visual C++ Redistributable (fixes missing VCRUNTIME140.dll error)
winget install Microsoft.VCRedist.2015+.x64
winget install Microsoft.VCRedist.2015+.x86

# 3. Rust toolchain
winget install Rustlang.Rustup
```

**Close and reopen PowerShell** so `cargo` and `rustup` are added to PATH, then add your target and verify:
```powershell
# Add 64-bit and/or 32-bit Windows targets
rustup target add x86_64-pc-windows-msvc
rustup target add i686-pc-windows-msvc

# Verify installation
rustc --version; cargo --version
```

### Step 2: Build & Run (64-bit Windows)
```powershell
# Build
cargo build --release --target x86_64-pc-windows-msvc

# Run
.\target\x86_64-pc-windows-msvc\release\slaydesk.exe wallpaper
.\target\x86_64-pc-windows-msvc\release\slaydesk.exe set "C:\path\to\wallpaper.mp4"
.\target\x86_64-pc-windows-msvc\release\slaydesk.exe get
```

### Step 3: Open, Restart & Quit (64-bit PowerShell)
```powershell
# Open
Start-Process .\target\x86_64-pc-windows-msvc\release\slaydesk.exe -ArgumentList "wallpaper"

# Quit
Stop-Process -Name slaydesk -Force

# Restart
Stop-Process -Name slaydesk -Force -ErrorAction SilentlyContinue; Start-Process .\target\x86_64-pc-windows-msvc\release\slaydesk.exe -ArgumentList "wallpaper"
```

### Build & Run (32-bit Windows)
```powershell
# Build
cargo build --release --target i686-pc-windows-msvc

# Run
.\target\i686-pc-windows-msvc\release\slaydesk.exe wallpaper
.\target\i686-pc-windows-msvc\release\slaydesk.exe set "C:\path\to\wallpaper.mp4"
.\target\i686-pc-windows-msvc\release\slaydesk.exe get
```

### Open, Restart & Quit (32-bit PowerShell)
```powershell
# Open
Start-Process .\target\i686-pc-windows-msvc\release\slaydesk.exe -ArgumentList "wallpaper"

# Quit
Stop-Process -Name slaydesk -Force

# Restart
Stop-Process -Name slaydesk -Force -ErrorAction SilentlyContinue; Start-Process .\target\i686-pc-windows-msvc\release\slaydesk.exe -ArgumentList "wallpaper"
```
