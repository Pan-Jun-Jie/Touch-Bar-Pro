//
//  MemoryStatus.swift
//  Touch Bar Pro
//  内存监控视图组件
//  Created by mac on 2026/1/10.
//

import SwiftUI

struct MemoryStatus: View {
    @StateObject private var monitor = SystemMonitor.shared
    @State private var isHovered = false
    @State private var isPressed = false
    
    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                isPressed = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                    isPressed = false
                }
            }
            openActivityMonitorToMemory()
        }) {
            VStack(spacing: 12) {
                // 标题行
                HStack {
                    Image(systemName: "memorychip")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.green)
                    
                    Text("内存")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Text("\(Int(monitor.memoryUsage))%")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(memoryColor)
                }
                
                // 主内容区域
                HStack(spacing: 15) {
                    // 左侧：内存使用率环形图
                    ZStack {
                        Circle()
                            .stroke(Color.white.opacity(0.2), lineWidth: 8)
                            .frame(width: 70, height: 70)
                        
                        Circle()
                            .trim(from: 0.0, to: CGFloat(monitor.memoryUsage / 100.0))
                            .stroke(LinearGradient(
                                gradient: Gradient(colors: [.green, .blue]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing),
                                style: StrokeStyle(lineWidth: 8, lineCap: .round)
                            )
                            .frame(width: 70, height: 70)
                            .rotationEffect(Angle(degrees: -90))
                        
                        VStack(spacing: 2) {
                            Text("\(Int(monitor.memoryUsage))%")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundColor(.white)
                            Text("使用率")
                                .font(.system(size: 8))
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                    
                    // 右侧：内存频率和类型信息
                    VStack(alignment: .leading, spacing: 8) {
                        // 内存频率显示
                        VStack(alignment: .leading, spacing: 4) {
                            HStack(spacing: 6) {
                                Image(systemName: "gauge")
                                    .font(.system(size: 12))
                                    .foregroundColor(.orange)
                                
                                Text("内存频率")
                                    .font(.system(size: 10, weight: .medium))
                                    .foregroundColor(.white.opacity(0.8))
                            }
                            
                            Text("\(Int(monitor.memoryFrequency)) MHz")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundColor(.orange)
                        }
                        
                        // 内存类型显示
                        VStack(alignment: .leading, spacing: 2) {
                            Text("内存类型")
                                .font(.system(size: 9))
                                .foregroundColor(.white.opacity(0.6))
                            
                            Text(monitor.memoryType)
                                .font(.system(size: 10, weight: .medium))
                                .foregroundColor(.white.opacity(0.8))
                                .lineLimit(1)
                                .minimumScaleFactor(0.8)
                        }
                    }
                    .padding(.leading, 5)
                }
                
                // 底部进度条和状态信息
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text("内存使用")
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.8))
                        
                        Spacer()
                        
                        Text(monitor.memoryInfo)
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.white)
                    }
                    
                    GeometryReader { geometry in
                        ZStack(alignment: .leading) {
                            Rectangle()
                                .fill(Color.white.opacity(0.2))
                                .frame(height: 6)
                                .cornerRadius(3)
                            
                            Rectangle()
                                .fill(LinearGradient(
                                    gradient: Gradient(colors: [.green, .blue]),
                                    startPoint: .leading,
                                    endPoint: .trailing))
                                .frame(width: geometry.size.width * CGFloat(monitor.memoryUsage / 100.0),
                                     height: 6)
                                .cornerRadius(3)
                        }
                    }
                    .frame(height: 6)
                }
            }
            .padding(16)
            .frame(width: 220, height: 220)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isHovered ? Color.green.opacity(0.1) : Color(.sRGB, white: 0.15, opacity: 0.9))
                    .scaleEffect(isPressed ? 0.98 : 1.0)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isHovered ? Color.green.opacity(0.5) : Color.white.opacity(0.1), lineWidth: 1)
            )
        }
        .buttonStyle(PlainButtonStyle())
        .onHover { hovering in
            withAnimation(.easeInOut(duration: 0.3)) {
                isHovered = hovering
            }
        }
    }
    
    private var memoryColor: Color {
        switch monitor.memoryUsage {
        case 0..<60: return .green
        case 60..<80: return .yellow
        default: return .red
        }
    }
    
    private func openActivityMonitorToMemory() {
        print("🖥️ 打开活动监视器 - 内存部分")
        // 您原有的跳转逻辑
    }
}
