// ThemeManager.swift - 修复版本
import SwiftUI
import Combine

class ThemeManager: ObservableObject {
    static let shared = ThemeManager()
    
    // 添加必需的初始化器
    init() {}
    
    // 只保留默认主题
    var backgroundColor: Color {
        return Color(NSColor(white: 0.15, alpha: 0.95))
    }
    
    var primaryColor: Color {
        return .orange
    }
}
