// TouchBarView.swift
import SwiftUI
import AppKit

struct TouchBarView: View {
    private let moduleWidth: CGFloat = 240
    private let moduleHeight: CGFloat = 88
    
    var body: some View {
        HStack(spacing: 0) {
            // 第一列：四个功能模块
            VStack(spacing: 0) {
                BrightnessControl()
                    .frame(width: moduleWidth, height: moduleHeight)
                
                VolumeControl()
                    .frame(width: moduleWidth, height: moduleHeight)
                
                LaunchpadButton()
                    .frame(width: moduleWidth, height: moduleHeight)
                
                FinderButton()
                    .frame(width: moduleWidth, height: moduleHeight)
            }
            .frame(width: moduleWidth, height: 440)
            .background(Color(NSColor(white: 0.15, alpha: 0.9)))
            
            // 第二列：网络状态模块
            VStack(spacing: 0) {
                EthernetStatus()
                    .frame(width: moduleWidth, height: moduleHeight)
                
                WifiStatus()
                    .frame(width: moduleWidth, height: moduleHeight)
                
                BluetoothStatus()
                    .frame(width: moduleWidth, height: moduleHeight)
                
                SystemSettings()
                    .frame(width: moduleWidth, height: moduleHeight)
            }
            .frame(width: moduleWidth, height: 440)
            .background(Color(NSColor(white: 0.15, alpha: 0.9)))
            
            // 第三列：系统监控模块
            VStack(spacing: 0) {
                CPUStatus()
                    .frame(width: 220, height: 220)
                
                MemoryStatus()
                    .frame(width: 220, height: 220)
            }
            .frame(width: 220, height: 440)
            .background(Color(NSColor(white: 0.15, alpha: 0.9)))
            
            // 第四列：截屏和录屏模块
            VStack(spacing: 0) {
                ScreenshotStatus()
                    .frame(width: 220, height: 220)
                
                ScreenRecordingStatus()
                    .frame(width: 220, height: 220)
            }
            .frame(width: 220, height: 440)
            .background(Color(NSColor(white: 0.15, alpha: 0.9)))
            
            // 第五列：快速启动模块
            VStack(spacing: 0) {
                SafariBrowserButton()
                    .frame(width: 120, height: 110)
                
                FaceTimeButton()
                    .frame(width: 120, height: 110)
                
                iMessageButton()
                    .frame(width: 120, height: 110)
                
                AppStoreButton()
                    .frame(width: 120, height: 110)
            }
            .frame(width: 120, height: 440)
            .background(Color(NSColor(white: 0.15, alpha: 0.9)))
            
            // 第六列：系统工具模块
            VStack(spacing: 0) {
                NotesButton()
                    .frame(width: 120, height: 110)
                
                ActivityMonitorButton()
                    .frame(width: 120, height: 110)
                
                TerminalButton()
                    .frame(width: 120, height: 110)
                
                StickiesButton()
                    .frame(width: 120, height: 110)
            }
            .frame(width: 120, height: 440)
            .background(Color(NSColor(white: 0.15, alpha: 0.9)))
            .padding(.leading, 10)
            
            // 第七列：社交应用模块
            VStack(spacing: 0) {
                GitHubButton()
                    .frame(width: 120, height: 110)
                
                WeChatButton()
                    .frame(width: 120, height: 110)
                
                QQButton()
                    .frame(width: 120, height: 110)
                
                DouyinButton()
                    .frame(width: 120, height: 110)
            }
            .frame(width: 120, height: 440)
            .background(Color(NSColor(white: 0.15, alpha: 0.9)))
            .padding(.leading, 10)
            
            // 第八列：计算器模块
            CalculatorView()
                .frame(width: 400, height: 440)
                .padding(.leading, 10)
            
            // 第九列：右侧功能面板
            VStack(spacing: 0) {
                BatteryStatusView()
                    .frame(width: 190, height: 110)
                
                DateTimeView()
                    .frame(width: 190, height: 110)
                
                ShutdownButtonView()
                    .frame(width: 190, height: 110)
                
                ThemeSwitchView() // 简化的主题切换视图
                    .frame(width: 190, height: 110)
            }
            .frame(width: 190, height: 440)
            .padding(.leading, 10)
            
            // 空白区域
            Color.clear
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .frame(width: 1920, height: 440)
        .background(Color(NSColor(white: 0.12, alpha: 0.9)))
    }
}

// 快速启动按钮组件（恢复简单版本）
struct SafariBrowserButton: View {
    var body: some View {
        AppButtonView(
            systemImageName: "safari",
            appName: "Safari浏览器",
            action: {
                print("启动 Safari")
                AppLauncherService.shared.launchSafari()
            }
        )
    }
}

struct FaceTimeButton: View {
    var body: some View {
        AppButtonView(
            systemImageName: "video.circle.fill",
            appName: "FaceTime",
            action: {
                print("启动 FaceTime")
                AppLauncherService.shared.launchFaceTime()
            }
        )
    }
}

struct iMessageButton: View {
    var body: some View {
        AppButtonView(
            systemImageName: "message.fill",
            appName: "信息",
            action: {
                print("启动 iMessage")
                AppLauncherService.shared.launchiMessage()
            }
        )
    }
}

struct AppStoreButton: View {
    var body: some View {
        AppButtonView(
            systemImageName: "square.and.arrow.down.fill",
            appName: "App Store",
            action: {
                print("启动 App Store")
                AppLauncherService.shared.launchAppStore()
            }
        )
    }
}

// 系统工具按钮组件
struct NotesButton: View {
    var body: some View {
        AppButtonView(
            systemImageName: "note.text",
            appName: "备忘录",
            action: {
                print("启动备忘录")
                AppLauncherService.shared.launchNotes()
            }
        )
    }
}

struct ActivityMonitorButton: View {
    var body: some View {
        AppButtonView(
            systemImageName: "chart.bar.fill",
            appName: "活动监视器",
            action: {
                print("启动活动监视器")
                AppLauncherService.shared.launchActivityMonitor()
            }
        )
    }
}

struct TerminalButton: View {
    var body: some View {
        AppButtonView(
            systemImageName: "terminal",
            appName: "终端",
            action: {
                print("启动终端")
                AppLauncherService.shared.launchTerminal()
            }
        )
    }
}

struct StickiesButton: View {
    var body: some View {
        AppButtonView(
            systemImageName: "square.fill.on.square.fill",
            appName: "便签",
            action: {
                print("启动便签")
                AppLauncherService.shared.launchStickies()
            }
        )
    }
}

// 社交应用按钮组件
struct GitHubButton: View {
    var body: some View {
        AppButtonView(
            systemImageName: "point.3.connected.trianglepath.dotted",
            appName: "GitHub",
            action: {
                print("打开 GitHub")
                AppLauncherService.shared.launchGitHub()
            }
        )
    }
}

struct WeChatButton: View {
    var body: some View {
        AppButtonView(
            systemImageName: "message.fill",
            appName: "微信",
            action: {
                print("启动微信")
                AppLauncherService.shared.launchWeChat()
            }
        )
    }
}

struct QQButton: View {
    var body: some View {
        AppButtonView(
            systemImageName: "bubble.left.and.bubble.right.fill",
            appName: "QQ",
            action: {
                print("启动 QQ")
                AppLauncherService.shared.launchQQ()
            }
        )
    }
}

struct DouyinButton: View {
    var body: some View {
        AppButtonView(
            systemImageName: "video.fill",
            appName: "抖音",
            action: {
                print("启动抖音")
                AppLauncherService.shared.launchDouyin()
            }
        )
    }
}
