use std::env;
use std::fs;
use std::path::PathBuf;
#[cfg(target_os = "macos")]
use std::process::Command;

#[cfg(target_os = "windows")]
mod win;

fn config_path() -> PathBuf {
    let home = env::var("HOME")
        .or_else(|_| env::var("USERPROFILE"))
        .unwrap_or_else(|_| ".".to_string());
    PathBuf::from(home).join(".config/slaydesk/last_wallpaper.txt")
}

fn main() {
    let args: Vec<String> = env::args().collect();
    let cfg = config_path();

    if let Some(parent) = cfg.parent() {
        let _ = fs::create_dir_all(parent);
    }

    if args.len() < 2 {
        return;
    }

    match args[1].as_str() {
        "get" => {
            if let Ok(path) = fs::read_to_string(&cfg) {
                print!("{}", path.trim());
            }
        }
        "set" if args.len() >= 3 => {
            let _ = fs::write(&cfg, args[2].trim());
        }
        "wallpaper" => {
            if let Some(path) = args.get(2) {
                let _ = fs::write(&cfg, path.trim());
            }
            #[cfg(target_os = "macos")]
            {
                let app = env::current_exe()
                    .ok()
                    .and_then(|p| Some(p.parent()?.parent()?.parent()?.join("slaydesk.app")))
                    .unwrap_or_else(|| PathBuf::from("slaydesk.app"));
                let status = Command::new("open").arg(app).status();
                if let Err(err) = status {
                    eprintln!("slaydesk macos error: {err}");
                    std::process::exit(1);
                }
            }
            #[cfg(target_os = "windows")]
            if let Err(err) = win::run(args.get(2).map(String::as_str)) {
                eprintln!("slaydesk windows error: {err}");
                std::process::exit(1);
            }
        }
        _ => {}
    }
}
