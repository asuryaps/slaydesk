import Cocoa
import AVFoundation

class AppDelegate: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem!
    var windows: [NSWindow] = []
    var players: [AVPlayer] = []
    var observers: [NSObjectProtocol] = []
    var isPaused = false
    var currentVideoPath: String?

    var rustCorePath: String {
        let exeDir = (Bundle.main.executablePath! as NSString).deletingLastPathComponent
        return "\(exeDir)/slaydesk-core"
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        setupMenuBar()
        if let saved = runCore(args: ["get"]), !saved.isEmpty, FileManager.default.fileExists(atPath: saved) {
            loadWallpaper(path: saved)
        }
    }

    func setupMenuBar() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        statusItem.button?.title = "▣"

        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "Choose Video...", action: #selector(pickVideo), keyEquivalent: "o"))
        menu.addItem(NSMenuItem(title: "Pause / Resume", action: #selector(togglePause), keyEquivalent: "p"))
        menu.addItem(NSMenuItem(title: "Stop Wallpaper", action: #selector(clearWallpapers), keyEquivalent: "s"))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Quit slaydesk", action: #selector(quitApp), keyEquivalent: "q"))
        statusItem.menu = menu
    }

    @objc func pickVideo() {
        let panel = NSOpenPanel()
        panel.allowedContentTypes = [.mpeg4Movie, .quickTimeMovie]
        panel.allowsMultipleSelection = false
        panel.canChooseDirectories = false

        if panel.runModal() == .OK, let url = panel.url {
            _ = runCore(args: ["set", url.path])
            loadWallpaper(path: url.path)
        }
    }

    func syncLockScreenFrame(from url: URL) {
        DispatchQueue.global(qos: .utility).async {
            let asset = AVAsset(url: url)
            let generator = AVAssetImageGenerator(asset: asset)
            generator.appliesPreferredTrackTransform = true
            let time = CMTime(seconds: 0.5, preferredTimescale: 600)

            guard let cgImage = try? generator.copyCGImage(at: time, actualTime: nil) else {
                return
            }

            let rep = NSBitmapImageRep(cgImage: cgImage)
            guard let jpegData = rep.representation(using: .jpeg, properties: [.compressionFactor: 0.9]) else {
                return
            }

            let configDir = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent(".config/slaydesk")
            try? FileManager.default.createDirectory(at: configDir, withIntermediateDirectories: true)
            let imgURL = configDir.appendingPathComponent("lockscreen.jpg")

            do {
                try jpegData.write(to: imgURL, options: .atomic)
                DispatchQueue.main.async {
                    for screen in NSScreen.screens {
                        try? NSWorkspace.shared.setDesktopImageURL(imgURL, for: screen, options: [:])
                    }
                }
            } catch {}
        }
    }

    func loadWallpaper(path: String) {
        clearWallpapers()
        currentVideoPath = path
        let url = URL(fileURLWithPath: path)
        syncLockScreenFrame(from: url)

        for screen in NSScreen.screens {
            let window = NSWindow(
                contentRect: screen.frame,
                styleMask: [.borderless],
                backing: .buffered,
                defer: false
            )
            window.isReleasedWhenClosed = false
            window.level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.desktopWindow)) - 1)
            window.collectionBehavior = [.canJoinAllSpaces, .stationary, .ignoresCycle]
            window.ignoresMouseEvents = true
            window.isOpaque = false
            window.backgroundColor = .clear
            window.hasShadow = false

            let player = AVPlayer(url: url)
            player.isMuted = true
            player.actionAtItemEnd = .none

            let observer = NotificationCenter.default.addObserver(
                forName: .AVPlayerItemDidPlayToEndTime,
                object: player.currentItem,
                queue: .main
            ) { [weak player] _ in
                player?.seek(to: .zero)
                player?.play()
            }
            observers.append(observer)

            let layer = AVPlayerLayer(player: player)
            layer.frame = window.contentView!.bounds
            layer.videoGravity = .resizeAspectFill
            window.contentView?.wantsLayer = true
            window.contentView?.layer?.addSublayer(layer)

            window.orderFrontRegardless()
            player.play()

            windows.append(window)
            players.append(player)
        }
        isPaused = false
        statusItem.button?.title = "▣"
    }

    @objc func togglePause() {
        isPaused.toggle()
        players.forEach { isPaused ? $0.pause() : $0.play() }
        statusItem.button?.title = isPaused ? "▢" : "▣"
    }

    @objc func clearWallpapers() {
        for observer in observers {
            NotificationCenter.default.removeObserver(observer)
        }
        observers.removeAll()

        for player in players {
            player.pause()
            player.replaceCurrentItem(with: nil)
        }
        windows.forEach {
            $0.orderOut(nil)
            $0.close()
        }
        players.removeAll()
        windows.removeAll()
    }

    @objc func quitApp() {
        clearWallpapers()
        NSApplication.shared.terminate(nil)
    }

    func runCore(args: [String]) -> String? {
        let task = Process()
        task.executableURL = URL(fileURLWithPath: rustCorePath)
        task.arguments = args
        let pipe = Pipe()
        task.standardOutput = pipe
        try? task.run()
        task.waitUntilExit()
        let data = pipe.fileHandleForReading.readDataToEndOfFile()
        return String(data: data, encoding: .utf8)?.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
