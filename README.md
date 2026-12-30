# slaydesk

Lightweight live desktop wallpaper utility built in **Rust** for **macOS** and **Windows**.

## Windows (Pre-built `.exe`)

No Rust, Cargo, or Build Tools required.

1. Go to the [Releases](https://github.com/asuryaps/slaydesk/releases) page.
2. Download the file for your PC (ignore the auto-generated `Source code` zip/tar.gz files):
   - **64-bit Windows:** `slaydesk-windows-x64.exe`
   - **32-bit Windows:** `slaydesk-windows-x86.exe`
3. Open **File Explorer**, go to your **Downloads** folder (where the `.exe` is saved), click the **address bar**, type `powershell`, and press **Enter**.
4. Run:

```powershell
# Unblock the downloaded file (prevents Windows SmartScreen block)
Unblock-File .\slaydesk-windows-x64.exe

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

### Windows Troubleshooting

- **App closes immediately when double-clicked:** `slaydesk` is a CLI tool and needs arguments. Always run it from **PowerShell** inside the folder where the `.exe` is saved.
- **"`slaydesk-windows-x64.exe` is not recognized":** Make sure PowerShell is open in the **Downloads** folder (not `C:\Windows\System32>`). Use `cd ~\Downloads` or type `powershell` in the folder address bar.
- **Windows SmartScreen / Defender warning:** Run `Unblock-File .\slaydesk-windows-x64.exe` in PowerShell, or click **More info** -> **Run anyway**.
- **`VCRUNTIME140.dll` missing error:** Install the Microsoft Visual C++ Redistributable (`winget install Microsoft.VCRedist.2015+.x64` for 64-bit, or `.x86` for 32-bit) and restart your PC.
- **PowerShell opens in `System32`:** Close PowerShell and open it normally (do **not** use "Run as Administrator"), or type `cd ~\Downloads` first.

---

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
