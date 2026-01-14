//
//  CPUStatus.swift
//  Touch Bar Pro
//
//  CPU监控视图组件
//
//
import SwiftUI

import SwiftUI

struct CPUStatus: View {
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
            openActivityMonitorToCPU()
        }) {
            VStack(spacing: 12) {
                // 标题行
                HStack {
                    Image(systemName: "cpu")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.blue)
                        .scaleEffect(isHovered ? 1.1 : 1.0)
                    
                    Text("CPU")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Text("\(Int(monitor.cpuUsage))%")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(cpuColor)
                }
                
                // 主内容区域
                HStack(spacing: 15) {
                    // 左侧：CPU使用率环形图
                    ZStack {
                        Circle()
                            .stroke(Color.white.opacity(0.2), lineWidth: 8)
                            .frame(width: 70, height: 70)
                        
                        Circle()
                            .trim(from: 0.0, to: CGFloat(monitor.cpuUsage / 100.0))
                            .stroke(LinearGradient(
                                gradient: Gradient(colors: [.blue, .purple]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing),
                                style: StrokeStyle(lineWidth: 8, lineCap: .round)
                            )
                            .frame(width: 70, height: 70)
                            .rotationEffect(Angle(degrees: -90))
                        
                        VStack(spacing: 2) {
                            Text("\(Int(monitor.cpuUsage))%")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundColor(.white)
                            Text("使用率")
                                .font(.system(size: 8))
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                    
                    // 右侧：CPU型号信息
                    VStack(alignment: .leading, spacing: 8) {
                        // CPU型号显示
                        VStack(alignment: .leading, spacing: 4) {
                            HStack(spacing: 6) {
                                Image(systemName: "info.circle")
                                    .font(.system(size: 12))
                                    .foregroundColor(.green)
                                
                                Text("处理器")
                                    .font(.system(size: 10, weight: .medium))
                                    .foregroundColor(.white.opacity(0.8))
                            }
                            
                            Text(monitor.cpuModel)
                                .font(.system(size: 11, weight: .medium))
                                .foregroundColor(.green)
                                .lineLimit(2)
                                .minimumScaleFactor(0.8)
                        }
                        
                        // 架构信息显示
                        VStack(alignment: .leading, spacing: 2) {
                            Text("架构")
                                .font(.system(size: 9))
                                .foregroundColor(.white.opacity(0.6))
                            
                            Text(monitor.cpuArchitecture)
                                .font(.system(size: 10, weight: .medium))
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                    .padding(.leading, 5)
                }
                
                // 底部进度条和状态信息
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text("CPU负载")
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.8))
                        
                        Spacer()
                        
                        Text("\(String(format: "%.1f", monitor.cpuUsage))%")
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
                                    gradient: Gradient(colors: [.blue, .purple]),
                                    startPoint: .leading,
                                    endPoint: .trailing))
                                .frame(width: geometry.size.width * CGFloat(monitor.cpuUsage / 100.0),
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
                    .fill(isHovered ? Color.blue.opacity(0.1) : Color(.sRGB, white: 0.15, opacity: 0.9))
                    .scaleEffect(isPressed ? 0.98 : 1.0)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isHovered ? Color.blue.opacity(0.5) : Color.white.opacity(0.1), lineWidth: 1)
            )
        }
        .buttonStyle(PlainButtonStyle())
        .onHover { hovering in
            withAnimation(.easeInOut(duration: 0.3)) {
                isHovered = hovering
            }
        }
    }
    
    private var cpuColor: Color {
        switch monitor.cpuUsage {
        case 0..<50: return .green
        case 50..<80: return .yellow
        default: return .red
        }
    }
    
    private func openActivityMonitorToCPU() {
        print("🖥️ 打开活动监视器 - CPU部分")
        // 您原有的跳转逻辑
    }
}
