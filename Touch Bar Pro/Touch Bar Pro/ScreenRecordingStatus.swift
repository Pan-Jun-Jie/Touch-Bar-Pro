//
//  ScreenRecordingStatus.swift
//  Touch Bar Pro
//

import SwiftUI
import AppKit

struct ScreenRecordingStatus: View {
    @State private var isHovered = false
    
    var body: some View {
        Button(action: {
            openScreenshotAppForRecording()
        }) {
            VStack(spacing: 10) {
                Image(systemName: "record.circle")
                    .font(.system(size: 36))
                    .foregroundColor(.red)
                    .symbolEffect(.bounce, value: isHovered)
                
                Text("录屏")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                
                Text("打开录屏功能")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(isHovered ? Color.red.opacity(0.3) : Color.clear)
            )
        }
        .buttonStyle(PlainButtonStyle())
        .onHover { hovering in
            withAnimation(.easeInOut(duration: 0.2)) {
                isHovered = hovering
            }
        }
        .padding(16)
        .frame(width: 220, height: 220)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.sRGB, white: 0.15, opacity: 0.9))
        )
    }
    
    private func openScreenshotAppForRecording() {
        // 触觉反馈
        NSHapticFeedbackManager.defaultPerformer.perform(.levelChange, performanceTime: .now)
        
        print("🎥 打开系统截屏应用（录屏功能）")
        
        // 直接打开系统截屏应用
        let success = NSWorkspace.shared.launchApplication("Screenshot")
        
        if success {
            print("✅ 截屏应用打开成功，用户可选择录屏功能")
        } else {
            print("❌ 截屏应用打开失败，尝试备用方案")
            
            // 备用方案：使用系统路径
            let screenshotURL = URL(fileURLWithPath: "/System/Library/CoreServices/Screenshot.app")
            NSWorkspace.shared.open(screenshotURL)
        }
        
        // 按钮动画反馈
        withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
            isHovered = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                withAnimation {
                    isHovered = false
                }
            }
        }
    }
}
