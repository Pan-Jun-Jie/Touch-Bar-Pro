//
//  AppLauncherService.swift
//  Touch Bar Pro
//
//  Created by mac on 2026/1/11.
//

import Foundation
import AppKit
import Combine

class AppLauncherService: ObservableObject {
    static let shared = AppLauncherService()
    
    /// 启动指定Bundle Identifier的应用
    func launchApp(bundleIdentifier: String, appName: String) {
        let workspace = NSWorkspace.shared
        
        // 尝试通过bundle identifier打开应用
        guard let appURL = workspace.urlForApplication(withBundleIdentifier: bundleIdentifier) else {
            print("未找到应用: \(appName)")
            showNotification(title: "打开失败", message: "未找到\(appName)应用")
            return
        }
        
        // 打开应用
        do {
            try workspace.openApplication(at: appURL, configuration: NSWorkspace.OpenConfiguration())
            print("成功打开: \(appName)")
            showNotification(title: "已启动", message: "正在打开\(appName)")
        } catch {
            print("打开应用失败: \(error.localizedDescription)")
            showNotification(title: "打开失败", message: "无法启动\(appName)")
        }
    }
    
    /// 显示通知
    private func showNotification(title: String, message: String) {
        let notification = NSUserNotification()
        notification.title = title
        notification.informativeText = message
        notification.soundName = NSUserNotificationDefaultSoundName
        NSUserNotificationCenter.default.deliver(notification)
    }
    
    // 原有应用启动方法
    func launchSafari() {
        launchApp(bundleIdentifier: "com.apple.Safari", appName: "Safari浏览器")
    }
    
    func launchFaceTime() {
        launchApp(bundleIdentifier: "com.apple.FaceTime", appName: "FaceTime通话")
    }
    
    func launchiMessage() {
        launchApp(bundleIdentifier: "com.apple.MobileSMS", appName: "iMessage")
    }
    
    func launchAppStore() {
        launchApp(bundleIdentifier: "com.apple.AppStore", appName: "App Store")
    }
    
    // 新增的四个应用启动方法
    func launchNotes() {
        launchApp(bundleIdentifier: "com.apple.Notes", appName: "备忘录")
    }
    
    func launchActivityMonitor() {
        launchApp(bundleIdentifier: "com.apple.ActivityMonitor", appName: "活动监视器")
    }
    
    func launchTerminal() {
        launchApp(bundleIdentifier: "com.apple.Terminal", appName: "终端")
    }
    
    func launchStickies() {
        launchApp(bundleIdentifier: "com.apple.Stickies", appName: "便签")
    }
    
    // 新增的四个社交应用启动方法
    func launchGitHub() {
        // 使用系统默认浏览器打开GitHub
        if let url = URL(string: "https://github.com") {
            NSWorkspace.shared.open(url)
            print("正在使用默认浏览器打开GitHub")
            showNotification(title: "正在打开", message: "使用浏览器打开GitHub")
        }
    }
    
    func launchWeChat() {
        // 尝试通过bundle identifier打开微信，如果失败则跳转官网下载页
        let bundleIdentifier = "com.tencent.xinWeChat"
        let downloadURL = "https://weixin.qq.com/"
        
        if !launchAppWithResult(bundleIdentifier: bundleIdentifier, appName: "微信") {
            // 如果微信未安装，跳转官网下载页
            if let url = URL(string: downloadURL) {
                NSWorkspace.shared.open(url)
                print("微信未安装，跳转官网下载页面")
                showNotification(title: "微信未安装", message: "正在打开微信官网下载页面")
            }
        }
    }
    
    func launchQQ() {
        // 尝试打开QQ，如果失败则跳转官网下载页
        let bundleIdentifier = "com.tencent.qq"
        let downloadURL = "https://im.qq.com/macqq/"
        
        if !launchAppWithResult(bundleIdentifier: bundleIdentifier, appName: "QQ") {
            if let url = URL(string: downloadURL) {
                NSWorkspace.shared.open(url)
                print("QQ未安装，跳转官网下载页面")
                showNotification(title: "QQ未安装", message: "正在打开QQ官网下载页面")
            }
        }
    }
    
    func launchDouyin() {
        // 尝试打开抖音，如果失败则跳转官网下载页
        let bundleIdentifier = "com.bytedance.douyin.desktop"
        let downloadURL = "https://www.douyin.com/download"
        
        if !launchAppWithResult(bundleIdentifier: bundleIdentifier, appName: "抖音") {
            if let url = URL(string: downloadURL) {
                NSWorkspace.shared.open(url)
                print("抖音未安装，跳转官网下载页面")
                showNotification(title: "抖音未安装", message: "正在打开抖音官网下载页面")
            }
        }
    }
    
    // 辅助方法：带返回值的应用启动（用于检测应用是否存在）
    private func launchAppWithResult(bundleIdentifier: String, appName: String) -> Bool {
        let workspace = NSWorkspace.shared
        
        guard let appURL = workspace.urlForApplication(withBundleIdentifier: bundleIdentifier) else {
            print("未找到应用: \(appName)")
            return false
        }
        
        do {
            try workspace.openApplication(at: appURL, configuration: NSWorkspace.OpenConfiguration())
            print("成功打开: \(appName)")
            showNotification(title: "已启动", message: "正在打开\(appName)")
            return true
        } catch {
            print("打开应用失败: \(error.localizedDescription)")
            showNotification(title: "打开失败", message: "无法启动\(appName)")
            return false
        }
    }
    
    // MARK: - 系统设置面板打开方法
    
    /// 打开系统偏好设置
    func openSystemPreferences(to pane: String? = nil) {
        let workspace = NSWorkspace.shared
        
        if let specificPane = pane {
            // 方案一：使用 AppleScript 精确定位到特定设置面板（推荐）
            let script = """
            tell application "System Settings"
                activate
                reveal pane id "\(specificPane)"
            end tell
            """
            
            var error: NSDictionary?
            if let scriptObject = NSAppleScript(source: script) {
                scriptObject.executeAndReturnError(&error)
                if let error = error {
                    print("AppleScript 执行失败: \(error)")
                    // 方案二：备用方案，直接打开系统设置
                    let url = URL(fileURLWithPath: "/System/Library/PreferencePanes/\(specificPane).prefPane")
                    if workspace.open(url) {
                        print("通过备用方案打开: \(specificPane)")
                    }
                }
            }
        } else {
            // 如果未指定面板，则直接打开系统设置主界面
            if let url = URL(string: "x-apple.systempreferences:com.apple.preference") {
                workspace.open(url)
            }
        }
    }
    
    /// 专门用于打开网络设置
    func openNetworkSettings() {
        // 使用 AppleScript 打开网络设置
        let script = """
        tell application "System Settings"
            activate
            reveal pane id "com.apple.Network-Settings.extension"
        end tell
        """
        
        var error: NSDictionary?
        if let scriptObject = NSAppleScript(source: script) {
            scriptObject.executeAndReturnError(&error)
            if let error = error {
                print("打开网络设置失败: \(error)")
                // 备用方案：直接打开网络偏好设置面板
                let url = URL(fileURLWithPath: "/System/Library/PreferencePanes/Network.prefPane")
                NSWorkspace.shared.open(url)
            }
        }
    }
    
    /// 专门用于打开 Wi-Fi 设置
    func openWifiSettings() {
        let script = """
        tell application "System Settings"
            activate
            reveal pane id "com.apple.Wi-Fi-Settings.extension"
        end tell
        """
        
        var error: NSDictionary?
        if let scriptObject = NSAppleScript(source: script) {
            scriptObject.executeAndReturnError(&error)
            if let error = error {
                print("打开 Wi-Fi 设置失败: \(error)")
                // 备用方案
                let url = URL(fileURLWithPath: "/System/Library/PreferencePanes/Network.prefPane")
                NSWorkspace.shared.open(url)
            }
        }
    }
    
    /// 专门用于打开蓝牙设置
    func openBluetoothSettings() {
        let script = """
        tell application "System Settings"
            activate
            reveal pane id "com.apple.BluetoothSettings"
        end tell
        """
        
        var error: NSDictionary?
        if let scriptObject = NSAppleScript(source: script) {
            scriptObject.executeAndReturnError(&error)
            if let error = error {
                print("打开蓝牙设置失败: \(error)")
                // 备用方案
                let url = URL(fileURLWithPath: "/System/Library/PreferencePanes/Bluetooth.prefPane")
                NSWorkspace.shared.open(url)
            }
        }
    }
    
    /// 打开系统主设置界面
    func openSystemSettings() {
        openSystemPreferences() // 不传参数，打开主界面
    }
}
