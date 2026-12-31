use std::env;
use std::ffi::OsStr;
use std::fs;
use std::os::windows::ffi::OsStrExt;
use std::path::PathBuf;
use std::process::{Child, Command};
use std::ptr::null_mut;

use windows::core::{w, PCWSTR};
use windows::Win32::Foundation::{BOOL, HWND, LPARAM, LRESULT, RECT, WPARAM};
use windows::Win32::Graphics::Gdi::{
    EnumDisplayMonitors, GetMonitorInfoW, HDC, HMONITOR, MONITORINFO,
};
use windows::Win32::UI::WindowsAndMessaging::{
    CreateWindowExW, DefWindowProcW, DispatchMessageW, FindWindowExW, FindWindowW, GetMessageW,
    GetSystemMetrics, PostQuitMessage, RegisterClassW, SendMessageTimeoutW, SetParent,
    SetWindowPos, ShowWindow, HWND_BOTTOM, MSG, SMTO_NORMAL, SM_XVIRTUALSCREEN, SM_YVIRTUALSCREEN,
    SWP_NOACTIVATE, SW_SHOW, WM_DESTROY, WNDCLASSW, WS_CHILD, WS_EX_NOACTIVATE, WS_EX_TRANSPARENT,
    WS_VISIBLE,
};

fn config_path() -> PathBuf {
    if let Ok(appdata) = env::var("APPDATA") {
        return PathBuf::from(appdata).join("slaydesk").join("last_wallpaper.txt");
    }
    if let Ok(profile) = env::var("USERPROFILE") {
        return PathBuf::from(profile)
            .join(".config")
            .join("slaydesk")
            .join("last_wallpaper.txt");
    }
    PathBuf::from(".config/slaydesk/last_wallpaper.txt")
}

fn find_mpv() -> Option<PathBuf> {
    if let Ok(exe) = env::current_exe() {
        if let Some(dir) = exe.parent() {
            let local_mpv = dir.join("mpv.exe");
            if local_mpv.exists() {
                return Some(local_mpv);
            }
        }
    }
    Some(PathBuf::from("mpv"))
}

fn to_wide(s: &str) -> Vec<u16> {
    OsStr::new(s).encode_wide().chain(Some(0)).collect()
}

unsafe extern "system" fn wnd_proc(
    hwnd: HWND,
    msg: u32,
    wparam: WPARAM,
    lparam: LPARAM,
) -> LRESULT {
    if msg == WM_DESTROY {
        PostQuitMessage(0);
        return LRESULT(0);
    }
    DefWindowProcW(hwnd, msg, wparam, lparam)
}

unsafe fn find_worker_w() -> Result<HWND, String> {
    let progman = FindWindowW(w!("Progman"), None)
        .map_err(|e| format!("FindWindowW(Progman) failed: {e}"))?;
    if progman.0.is_null() {
        return Err("Progman window not found".into());
    }

    let mut result: usize = 0;
    let _ = SendMessageTimeoutW(
        progman,
        0x052C,
        WPARAM(0xD),
        LPARAM(0x1),
        SMTO_NORMAL,
        1000,
        Some(&mut result),
    );

    let mut worker_w = HWND(null_mut());
    let mut current = HWND(null_mut());
    loop {
        current = FindWindowExW(None, current, w!("WorkerW"), None).unwrap_or(HWND(null_mut()));
        if current.0.is_null() {
            break;
        }
        let shell_view = FindWindowExW(current, None, w!("SHELLDLL_DefView"), None)
            .unwrap_or(HWND(null_mut()));
        if !shell_view.0.is_null() {
            worker_w =
                FindWindowExW(None, current, w!("WorkerW"), None).unwrap_or(HWND(null_mut()));
            break;
        }
    }

    if worker_w.0.is_null() {
        worker_w =
            FindWindowExW(progman, HWND(null_mut()), w!("WorkerW"), None).unwrap_or(HWND(null_mut()));
    }
    if worker_w.0.is_null() {
        worker_w = progman;
    }
    Ok(worker_w)
}

unsafe extern "system" fn monitor_enum_proc(
    hmonitor: HMONITOR,
    _hdc: HDC,
    _lprc: *mut RECT,
    ldata: LPARAM,
) -> BOOL {
    let rects = &mut *(ldata.0 as *mut Vec<RECT>);
    let mut info = MONITORINFO {
        cbSize: std::mem::size_of::<MONITORINFO>() as u32,
        ..Default::default()
    };
    if GetMonitorInfoW(hmonitor, &mut info).as_bool() {
        rects.push(info.rcMonitor);
    }
    BOOL(1)
}

fn kill_children(children: &mut Vec<Child>) {
    for child in children.iter_mut() {
        let _ = child.kill();
        let _ = child.wait();
    }
}

pub fn run(video_arg: Option<&str>) -> Result<(), String> {
    let video_path = match video_arg {
        Some(p) if !p.trim().is_empty() => p.trim().trim_matches('"').to_string(),
        _ => {
            let cfg = config_path();
            let saved = fs::read_to_string(&cfg)
                .map_err(|_| "No wallpaper set yet. Run: slaydesk set \"<video.mp4>\"".to_string())?;
            saved.trim().trim_matches('"').to_string()
        }
    };

    if !PathBuf::from(&video_path).exists() {
        return Err(format!("Wallpaper file not found: {video_path}"));
    }

    let mpv_bin = find_mpv().ok_or_else(|| "mpv.exe not found".to_string())?;
    let mut children: Vec<Child> = Vec::new();

    unsafe {
        let worker_w = find_worker_w()?;
        let virtual_x = GetSystemMetrics(SM_XVIRTUALSCREEN);
        let virtual_y = GetSystemMetrics(SM_YVIRTUALSCREEN);

        let mut monitors: Vec<RECT> = Vec::new();
        let _ = EnumDisplayMonitors(
            None,
            None,
            Some(monitor_enum_proc),
            LPARAM(&mut monitors as *mut Vec<RECT> as isize),
        );
        if monitors.is_empty() {
            return Err("No monitors detected".into());
        }

        let class_name = to_wide("SlaydeskWorkerHost");
        let wc = WNDCLASSW {
            lpfnWndProc: Some(wnd_proc),
            lpszClassName: PCWSTR(class_name.as_ptr()),
            ..Default::default()
        };
        RegisterClassW(&wc);

        let origin_x = monitors[0].left;
        let origin_y = monitors[0].top;

        for rect in monitors {
            let x = rect.left - origin_x;
            let y = rect.top - origin_y;
            let width = rect.right - rect.left;
            let height = rect.bottom - rect.top;

            let hwnd = match CreateWindowExW(
                WS_EX_TRANSPARENT | WS_EX_NOACTIVATE,
                PCWSTR(class_name.as_ptr()),
                w!("slaydesk"),
                WS_CHILD | WS_VISIBLE,
                x,
                y,
                width,
                height,
                worker_w,
                None,
                None,
                None,
            ) {
                Ok(h) => h,
                Err(e) => {
                    kill_children(&mut children);
                    return Err(format!("CreateWindowExW failed: {e}"));
                }
            };

            let _ = SetParent(hwnd, worker_w);
            let _ = SetWindowPos(hwnd, HWND_BOTTOM, x, y, width, height, SWP_NOACTIVATE);
            let _ = ShowWindow(hwnd, SW_SHOW);

            let wid = format!("--wid={}", hwnd.0 as isize);
            let child = match Command::new(&mpv_bin)
                .args([
                    &wid,
                    "--loop-file=inf",
                    "--no-audio",
                    "--no-border",
                    "--no-osc",
                    "--no-osd-bar",
                    "--input-default-bindings=no",
                    "--input-vo-keyboard=no",
                    "--panscan=1.0",
                    "--hwdec=auto",
                    &video_path,
                ])
                .spawn()
            {
                Ok(c) => c,
                Err(e) => {
                    kill_children(&mut children);
                    return Err(format!(
                        "Failed to start mpv ({e}). Put mpv.exe next to slaydesk-windows-x64.exe / slaydesk-windows-x86.exe or install mpv in PATH."
                    ));
                }
            };

            children.push(child);
        }

        let mut msg = MSG::default();
        while GetMessageW(&mut msg, None, 0, 0).as_bool() {
            DispatchMessageW(&msg);
        }
    }

    kill_children(&mut children);
    Ok(())
}
