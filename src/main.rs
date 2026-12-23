use std::env;
use std::fs;
use std::path::PathBuf;

fn config_path() -> PathBuf {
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
        _ => {}
    }
}
