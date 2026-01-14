



//ScreenRecordingService.swift

import Foundation
import AppKit
import Combine  // 添加这行导入语句

class ScreenRecordingService: ObservableObject {
    static let shared = ScreenRecordingService()
    
    // 模拟 Command+Shift+5 呼出系统录屏控制栏
    func openSystemScreenRecording() {
        simulateKeyPress(keyCode: 0x17, modifiers: [.maskCommand, .maskShift]) // 0x17 是数字键5
        showNotification(title: "录屏工具已就绪", message: "按下 ⌘⇧5，请使用控制栏选择模式")
    }
    
    private func simulateKeyPress(keyCode: CGKeyCode, modifiers: CGEventFlags) {
        guard let keyDownEvent = CGEvent(keyboardEventSource: nil, virtualKey: keyCode, keyDown: true) else { return }
        keyDownEvent.flags = modifiers
        keyDownEvent.post(tap: .cghidEventTap)
        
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
