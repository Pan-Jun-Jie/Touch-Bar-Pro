//
//  ShutdownButtonView.swift
//  Touch Bar Pro
//
//  Created by mac on 2026/1/13.
//

import SwiftUI

struct ShutdownButtonView: View {
    @State private var showingAlert = false
    @State private var isPressed = false
    @State private var isHovering = false
    @State private var pulseGlow = false
    
    var body: some View {
        Button(action: {
            showingAlert = true
        }) {
            VStack(spacing: 12) {
                // 标题
                HStack {
                    Image(systemName: "power")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(isHovering ? .red.opacity(0.9) : .red)
                        .scaleEffect(isHovering ? 1.3 : 1.0)
                    
                    Text("系统关机")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                    
                    Spacer()
                }
                .padding(.horizontal, 12)
                
                // 关机图标
                ZStack {
                    Circle()
                        .fill(Color.red.opacity(isHovering ? 0.3 : 0.2))
                        .frame(width: 50, height: 50)
                        .scaleEffect(isHovering ? 1.1 : 1.0)
                    
                    Image(systemName: "power")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(isHovering ? .white : .red)
                        .scaleEffect(isPressed ? 0.9 : (isHovering ? 1.1 : 1.0))
                }
                
                Text("点击关机")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.white)
                    .scaleEffect(isHovering ? 1.05 : 1.0)
                
                Text("安全关闭计算机")
                    .font(.system(size: 10))
                    .foregroundColor(isHovering ? .white.opacity(0.8) : .white.opacity(0.6))
                
                Spacer()
            }
            .padding(.vertical, 8)
            .frame(width: 190, height: 110)
            .background(
                Color(NSColor(white: isHovering ? 0.2 : 0.15, alpha: 0.95))
            )
            .cornerRadius(8)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(isHovering ? Color.red.opacity(0.8) : Color.white.opacity(0.2), lineWidth: isHovering ? 2 : 1)
            )
            .scaleEffect(isPressed ? 0.95 : (isHovering ? 1.02 : 1.0))
            .shadow(color: isHovering ? .red.opacity(0.3) : .clear, radius: 10)
        }
        .buttonStyle(PlainButtonStyle())
        .onHover { hovering in
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                isHovering = hovering
            }
            
            // 悬停时添加脉动效果
            if hovering {
                withAnimation(.easeInOut(duration: 1).repeatForever(autoreverses: true)) {
                    pulseGlow = true
                }
            } else {
                withAnimation(.easeOut(duration: 0.3)) {
                    pulseGlow = false
                }
            }
        }
        .onLongPressGesture(minimumDuration: 0.1, maximumDistance: 50) { pressing in
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressed = pressing
            }
        } perform: {}
        .alert("确认关机", isPresented: $showingAlert) {
            Button("取消", role: .cancel) { }
            Button("关机", role: .destructive) {
                shutdownSystem()
            }
        } message: {
            Text("您确定要立即关闭计算机吗？")
        }
    }
    
    private func shutdownSystem() {
        let task = Process()
        task.launchPath = "/usr/sbin/shutdown"
        task.arguments = ["-h", "now"]
        do {
            try task.run()
        } catch {
            print("关机失败: \(error)")
        }
    }
}
