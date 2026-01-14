//
//  SystemControl.swift
//  Touch Bar Pro
//
//  Created by mac on 2026/1/10.
//

import IOKit.ps
import AppKit

enum SystemControl {
    // 亮度控制
    static var currentBrightness: Float {
        var brightness: Float = 0.5
        let service = IOServiceGetMatchingService(kIOMasterPortDefault, IOServiceMatching("IODisplayConnect"))
        IODisplayGetFloatParameter(service, 0, kIODisplayBrightnessKey as CFString, &brightness)
        IOObjectRelease(service)
        return brightness
    }
    
    static func setBrightness(_ value: Float) {
        let service = IOServiceGetMatchingService(kIOMasterPortDefault, IOServiceMatching("IODisplayConnect"))
        IODisplaySetFloatParameter(service, 0, kIODisplayBrightnessKey as CFString, value)
        IOObjectRelease(service)
    }
    
    // 音量控制
    static func setVolume(_ value: Float) {
        let volume = value * 100 // 转换为百分比
        
        // 方法1: 使用AppleScript (需要授权)
        let script = """
        set volume output volume \(volume)
        """
        
        if let appleScript = NSAppleScript(source: script) {
            var errorDict: NSDictionary?
            appleScript.executeAndReturnError(&errorDict)
            if let error = errorDict {
                print("音量设置错误: \(error)")
                
                // 方法2: 使用命令行工具作为备用方案
                setVolumeUsingCommandLine(value: volume)
            }
        }
    }
    
    // 使用命令行工具设置音量
    private static func setVolumeUsingCommandLine(value: Float) {
        let task = Process()
        task.launchPath = "/usr/bin/osascript"
        task.arguments = ["-e", "set volume output volume \(value)"]
        task.launch()
    }
    
    // 静音控制
    static func setMute(_ muted: Bool) {
        let script = """
        set volume with output muted \(muted)
        """
        
        if let appleScript = NSAppleScript(source: script) {
            var errorDict: NSDictionary?
            appleScript.executeAndReturnError(&errorDict)
            if let error = errorDict {
                print("静音设置错误: \(error)")
                
                // 备用方案：使用命令行工具
                let task = Process()
                task.launchPath = "/usr/bin/osascript"
                task.arguments = ["-e", "set volume with output muted \(muted)"]
                task.launch()
            }
        }
    }
    
    // 获取当前音量 (需要AppleScript授权)
    static func getCurrentVolume() -> Float {
        let script = """
        output volume of (get volume settings)
        """
        
        if let appleScript = NSAppleScript(source: script) {
            var errorDict: NSDictionary?
            let output = appleScript.executeAndReturnError(&errorDict)
            if let error = errorDict {
                print("获取音量错误: \(error)")
                return 0.5
            }
            return Float(output.int32Value) / 100.0
        }
        return 0.5
    }
    
    // 获取当前静音状态
    static func getCurrentMuteState() -> Bool {
        let script = """
        output muted of (get volume settings)
        """
        
        if let appleScript = NSAppleScript(source: script) {
            var errorDict: NSDictionary?
            let output = appleScript.executeAndReturnError(&errorDict)
            if let error = errorDict {
                print("获取静音状态错误: \(error)")
                return false
            }
            return output.booleanValue
        }
        return false
    }
}
