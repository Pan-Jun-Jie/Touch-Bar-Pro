import SwiftUI
import Cocoa
import Combine

@main
struct Touch_Bar_ProApp: App {
    @StateObject private var appState = AppState()
    
    var body: some Scene {
        WindowGroup {
            EmptyView()
                .onAppear {
                    // 关闭所有默认窗口
                    NSApplication.shared.windows.forEach { $0.close() }
                    appState.setupTouchBarWindow()
                }
        }
        .commands {
            CommandGroup(replacing: .newItem) {}
            CommandMenu("Touch Bar") {
                Button("切换全屏") {
                    appState.toggleZoom()
                }
                .keyboardShortcut("z")
            }
        }
    }
}

class AppState: ObservableObject {
    @Published var isZoomed: Bool = false
    var touchBarWindow: TouchBarWindow?
    
    func setupTouchBarWindow() {
        // 优先寻找1920px宽度的外接屏幕，否则使用主屏幕
        let targetScreen = NSScreen.screens.first(where: { $0.frame.width == 1920 }) ?? NSScreen.main!
        
        // 恢复原始1920x440尺寸
        let windowWidth: CGFloat = 1920
        let windowHeight: CGFloat = 440
        
        let windowRect = NSRect(x: targetScreen.frame.midX - windowWidth/2,
                              y: targetScreen.frame.minY,
                              width: windowWidth,
                              height: windowHeight)
        
        let window = TouchBarWindow(contentRect: windowRect,
                                  styleMask: [.titled, .closable, .miniaturizable, .resizable, .fullSizeContentView],
                                  backing: .buffered,
                                  defer: false)
        
        // 设置窗口内容
        window.contentView = NSHostingView(rootView: TouchBarView())
        window.makeKeyAndOrderFront(nil)
        
        self.touchBarWindow = window
        NSApp.setActivationPolicy(.accessory)
    }
    
    func toggleZoom() {
        isZoomed.toggle()
        touchBarWindow?.toggleZoom()
    }
}
