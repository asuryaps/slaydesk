use std::env;
use std::fs;
use std::path::PathBuf;
#[cfg(target_os = "macos")]
use std::process::Command;

#[cfg(target_os = "windows")]
mod win;

fn config_path() -> PathBuf {
    #[cfg(target_os = "windows")]
    {
        if let Ok(appdata) = env::var("APPDATA") {
            return PathBuf::from(appdata).join("slaydesk").join("last_wallpaper.txt");
        }
        if let Ok(profile) = env::var("USERPROFILE") {
            return PathBuf::from(profile).join(".config").join("slaydesk").join("last_wallpaper.txt");
        }
    }
    let home = env::var("HOME").unwrap_or_else(|_| ".".to_string());
    PathBuf::from(home).join(".config/slaydesk/last_wallpaper.txt")
}

fn main() {
    let args: Vec<String> = env::args().collect();
    let cfg = config_path();

    if let Some(parent) = cfg.parent() {
        let _ = fs::create_dir_all(parent);
    }

    if args.len() < 2 {
        println!("Usage:");
        println!("  slaydesk set \"<path-to-video.mp4>\"");
        println!("  slaydesk get");
        println!("  slaydesk wallpaper");
        return;
    }

    match args[1].as_str() {
        "get" => {
            match fs::read_to_string(&cfg) {
                Ok(path) if !path.trim().is_empty() => println!("{}", path.trim()),
                _ => println!("No wallpaper set yet."),
            }
        }
        "set" if args.len() >= 3 => {
            let cleaned = args[2].trim().trim_matches('"');
            if cleaned.is_empty() {
                eprintln!("Error: empty wallpaper path.");
                std::process::exit(1);
            }
            if let Err(err) = fs::write(&cfg, cleaned) {
                eprintln!("Error saving wallpaper path: {err}");
                std::process::exit(1);
            }
            println!("Saved wallpaper: {cleaned}");
        }
        "wallpaper" => {
            #[cfg(target_os = "macos")]
            {
                let app = env::current_exe()
                    .ok()
                    .and_then(|p| Some(p.parent()?.parent()?.parent()?.join("slaydesk.app")))
                    .unwrap_or_else(|| PathBuf::from("slaydesk.app"));
                if let Err(err) = Command::new("open").arg(app).status() {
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
        _ => {
            eprintln!("Unknown command: {}", args[1]);
            eprintln!("Use: set <path> | get | wallpaper");
            std::process::exit(1);
        }
    }
}
