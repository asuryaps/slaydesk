# slaydesk

Lightweight live desktop wallpaper utility built in **Rust** for **macOS** and **Windows**.

## Windows (Pre-built `.exe`)

No Rust, Cargo, or Build Tools required.

1. Go to the **Releases** page on GitHub:
   https://github.com/asuryaps/slaydesk/releases
2. Download the file for your PC:
   - **64-bit Windows:** `slaydesk-windows-x64.exe`
   - **32-bit Windows:** `slaydesk-windows-x86.exe`
3. Open **PowerShell** in the folder where the `.exe` is downloaded and run:

```powershell
# Set wallpaper
.\slaydesk-windows-x64.exe set "C:\path\to\wallpaper.mp4"

# Get current wallpaper path
.\slaydesk-windows-x64.exe get

# Open
Start-Process .\slaydesk-windows-x64.exe -ArgumentList "wallpaper"

# Quit
Stop-Process -Name slaydesk-windows-x64 -Force

# Restart
Stop-Process -Name slaydesk-windows-x64 -Force -ErrorAction SilentlyContinue; Start-Process .\slaydesk-windows-x64.exe -ArgumentList "wallpaper"
```

*(If you downloaded the 32-bit version, replace `slaydesk-windows-x64` with `slaydesk-windows-x86`.)*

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
