//
//  TouchBarWindow.swift
//  Touch Bar Pro
//

import SwiftUI
import AppKit

class TouchBarWindow: NSWindow {
    private var _isZoomed = false
    
    // 明确定义窗口标准尺寸常量
    private let windowWidth: CGFloat = 1920
    private let windowHeight: CGFloat = 440
    private var standardWindowSize: NSSize {
        return NSSize(width: windowWidth, height: windowHeight)
    }
    
    override init(contentRect: NSRect,
                styleMask style: NSWindow.StyleMask,
                backing backingStoreType: NSWindow.BackingStoreType,
                defer flag: Bool) {
        
        // 使用包含标题栏和标准按钮的窗口样式
        super.init(contentRect: contentRect,
                  styleMask: [.titled, .closable, .miniaturizable, .resizable, .fullSizeContentView],
                  backing: backingStoreType,
                  defer: flag)
        
        configureWindowSettings()
    }
    
    private func configureWindowSettings() {
        // 基础窗口设置
        self.level = .floating
        // 关键修复：添加全屏主窗口行为
        self.collectionBehavior = [.canJoinAllSpaces, .stationary, .fullScreenPrimary]
        
        // 外观优化
        self.titlebarAppearsTransparent = true
        self.titleVisibility = .hidden
        self.backgroundColor = NSColor(white: 0.12, alpha: 0.95)
        self.isOpaque = false
        self.hasShadow = true
        self.title = "Touch Bar Pro"
        
        // 窗口交互设置
        self.isMovableByWindowBackground = true
        self.isMovable = true
        
        // 强制锁定窗口尺寸为1920x440
        self.minSize = standardWindowSize
        self.maxSize = standardWindowSize
        self.setContentSize(standardWindowSize)
        
        print("窗口尺寸已设置为: \(standardWindowSize)，全屏功能已启用。")
    }
    
    // 重写此方法以支持标准全屏行为
    override func toggleFullScreen(_ sender: Any?) {
        // 调用父类实现，启用系统标准全屏功能
        super.toggleFullScreen(sender)
    }
    
    func toggleZoom() {
        NSAnimationContext.runAnimationGroup { context in
            context.duration = 0.3
            if self._isZoomed {
                // 恢复为1920x440标准尺寸
                if let screen = self.screen {
                    let xPos = screen.frame.midX - windowWidth/2
                    let yPos = screen.frame.minY
                    self.animator().setFrame(
                        NSRect(x: xPos, y: yPos,
                              width: windowWidth,
                              height: windowHeight),
                        display: true
                    )
                }
            } else {
                // 使用系统全屏API而不是手动设置frame
                self.toggleFullScreen(nil)
            }
        }
        self._isZoomed.toggle()
    }
    
    // 简化后的触摸事件处理
    override func sendEvent(_ event: NSEvent) {
        if event.type == .directTouch {
            let touches = event.touches(matching: .any, in: self.contentView)
            // 提供基础触觉反馈，具体手势识别交给 SwiftUI 处理
            NSHapticFeedbackManager.defaultPerformer.perform(.generic, performanceTime: .default)
        }
        super.sendEvent(event)
    }
    
    // 可选：添加全屏状态变化的代理方法以便调试
    func windowDidEnterFullScreen(_ notification: Notification) {
        print("窗口已进入全屏模式")
    }
    
    func windowDidExitFullScreen(_ notification: Notification) {
        print("窗口已退出全屏模式")
    }
}
