
//ScreenshotService.swift


import Foundation
import AppKit
import Combine  // 添加这行导入语句

class ScreenshotService: ObservableObject {
    static let shared = ScreenshotService()
    
    // 模拟 Command+Shift+3 进行全屏截屏
    func takeFullScreenScreenshot() {
        simulateKeyPress(keyCode: 0x14, modifiers: [.maskCommand, .maskShift]) // 0x14 是数字键3
        showNotification(title: "截屏已触发", message: "按下 ⌘⇧3，图片将保存到桌面")
    }
    
    // 模拟 Command+Shift+4 进行选区截屏
    func takeRegionScreenshot() {
        simulateKeyPress(keyCode: 0x13, modifiers: [.maskCommand, .maskShift]) // 确保是 0x13
        showNotification(title: "选区截屏已触发", message: "按下 ⌘⇧4，请用鼠标选择区域")
    }
    
    // 核心方法：模拟按键
    private func simulateKeyPress(keyCode: CGKeyCode, modifiers: CGEventFlags) {
        // 1. 创建按键按下事件
        guard let keyDownEvent = CGEvent(keyboardEventSource: nil, virtualKey: keyCode, keyDown: true) else { return }
        keyDownEvent.flags = modifiers
        keyDownEvent.post(tap: .cghidEventTap)
        
        // 2. 创建按键释放事件
        guard let keyUpEvent = CGEvent(keyboardEventSource: nil, virtualKey: keyCode, keyDown: false) else { return }
        keyUpEvent.flags = modifiers
        keyUpEvent.post(tap: .cghidEventTap)
    }
    
    private func showNotification(title: String, message: String) {
        let notification = NSUserNotification()
        notification.title = title
        notification.informativeText = message
        notification.soundName = NSUserNotificationDefaultSoundName
        NSUserNotificationCenter.default.deliver(notification)
    }
}
