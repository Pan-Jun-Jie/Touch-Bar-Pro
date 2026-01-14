//
//  RightSidePanel.swift
//  Touch Bar Pro
//
//  Created by mac on 2026/1/13.
//

// RightSidePanel.swift
// RightSidePanel.swift
import SwiftUI

struct RightSidePanel: View {
    @State private var currentTheme: AppTheme = .default
    
    enum AppTheme: CaseIterable {
        case `default`, darkElegant, blueTech, greenNature, purpleCreative
        
        var name: String {
            switch self {
            case .default: return "默认"
            case .darkElegant: return "暗色"
            case .blueTech: return "蓝色"
            case .greenNature: return "绿色"
            case .purpleCreative: return "紫色"
            }
        }
        
        var backgroundColor: Color {
            switch self {
            case .default: return Color(NSColor(white: 0.15, alpha: 0.95))
            case .darkElegant: return Color(NSColor(white: 0.1, alpha: 0.98))
            case .blueTech: return Color(NSColor(white: 0.12, alpha: 0.95))
            case .greenNature: return Color(NSColor(white: 0.13, alpha: 0.94))
            case .purpleCreative: return Color(NSColor(white: 0.11, alpha: 0.96))
            }
        }
    }
    
    var body: some View {
        VStack(spacing: 4) {
            // 1. 电池状态模块
            BatteryStatusView()
                .frame(height: 28)
                .background(Color.black.opacity(0.3))
                .cornerRadius(4)
            
            // 2. 时间日期模块
            DateTimeView()
                .frame(height: 28)
                .background(Color.black.opacity(0.3))
                .cornerRadius(4)
            
            // 3. 关机按钮模块
            ShutdownButtonView() // 确保这里正确引用了 ShutdownButtonView
                .frame(height: 28)
                .background(Color.black.opacity(0.3))
                .cornerRadius(4)
            
            // 4. 主题切换模块
            ThemeSwitchView()
                .frame(height: 28)
                .background(Color.black.opacity(0.3))
                .cornerRadius(4)
        }
        .frame(width: 190, height: 110)
        .padding(6)
        .background(currentTheme.backgroundColor)
        .cornerRadius(8)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.white.opacity(0.2), lineWidth: 1)
        )
    }
}
