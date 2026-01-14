//
//  ScreenManager.swift
//  Touch Bar Pro
//
//  Created by mac on 2026/1/10.
//

import AppKit

class ScreenManager {
    static func setupDisplay() {
        NotificationCenter.default.addObserver(
            forName: NSApplication.didChangeScreenParametersNotification,
            object: nil,
            queue: .main
        ) { _ in
            // 屏幕配置变化时重新定位窗口
            NotificationCenter.default.post(name: .screenConfigurationChanged, object: nil)
        }
    }
    
    static func getExternalDisplay() -> NSScreen? {
        NSScreen.screens.first { $0.frame.width == 1920 }
    }
}

extension Notification.Name {
    static let screenConfigurationChanged = Notification.Name("screenConfigurationChanged")
}
