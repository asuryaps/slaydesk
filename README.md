# slaydesk

Lightweight live desktop wallpaper utility built in **Rust** for **macOS** and **Windows**.

## Windows (Easy Setup — Double-Click)

No Rust, Cargo, Build Tools, or PowerShell commands required.

1. Go to the [Releases](https://github.com/asuryaps/slaydesk/releases) page.
2. Download **both** files into the **same folder** (e.g., `Downloads`):
   - Your PC version: `slaydesk-windows-x64.exe` (64-bit) or `slaydesk-windows-x86.exe` (32-bit)
   - The launcher: `slaydesk.bat`
   *(Ignore the auto-generated `Source code` zip/tar.gz files.)*
3. **Double-click `slaydesk.bat`**.
   - A numbered menu (`1-5`) will open:
     - `[1]` Set wallpaper (drag & drop your `.mp4` file and press Enter)
     - `[2]` Start / Open wallpaper
     - `[3]` Restart wallpaper
     - `[4]` Quit wallpaper
     - `[5]` Show current wallpaper path

### Windows Troubleshooting

- **"Windows protected your PC" (SmartScreen popup):** Click **More info** -> **Run anyway**.
- **"`slaydesk` executable not found in this folder":** Make sure `slaydesk.bat` and the `.exe` file are kept together in the **exact same folder**.
- **`VCRUNTIME140.dll` missing error:** Install Microsoft Visual C++ Redistributable (`winget install Microsoft.VCRedist.2015+.x64` for 64-bit, or `.x86` for 32-bit) and restart your PC.
- **If you want to run manually in PowerShell:** Open PowerShell in that folder (type `powershell` in the folder address bar) and run `.\slaydesk-windows-x64.exe set "C:\path\to\wallpaper.mp4"` followed by `.\slaydesk-windows-x64.exe wallpaper`.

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
