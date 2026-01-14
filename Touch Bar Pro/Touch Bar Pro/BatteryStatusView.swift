// BatteryStatusView.swift
import SwiftUI
import IOKit.ps

struct BatteryStatusView: View {
    @State private var batteryLevel: Float = 0.0
    @State private var isCharging = false
    @State private var hasBattery = true
    @State private var batteryStatusText = "检测中..."
    @State private var isPressed = false
    @State private var glowEffect = false
    @State private var isHovering = false
    
    var body: some View {
        Button(action: refreshBatteryInfo) {
            VStack(spacing: 8) {
                // 标题
                HStack {
                    Image(systemName: hasBattery ? "battery.100" : "powerplug")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(hasBattery ? batteryColor : .blue)
                        .symbolEffect(.bounce, value: glowEffect)
                        .scaleEffect(isHovering ? 1.2 : 1.0)
                    
                    Text(hasBattery ? "电池状态" : "电源状态")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    // 刷新按钮
                    Image(systemName: "arrow.clockwise")
                        .font(.system(size: 10))
                        .foregroundColor(isHovering ? .white : .white.opacity(0.5))
                        .rotationEffect(.degrees(isHovering ? 180 : 0))
                }
                .padding(.horizontal, 8)
                
                if hasBattery {
                    // 有电池状态
                    VStack(spacing: 6) {
                        // 电池图标和百分比
                        HStack(spacing: 10) {
                            // 电池图标
                            ZStack {
                                // 电池外壳
                                RoundedRectangle(cornerRadius: 2)
                                    .stroke(Color.white.opacity(isHovering ? 1.0 : 0.8), lineWidth: 1)
                                    .frame(width: 40, height: 20)
                                
                                // 电池正极
                                RoundedRectangle(cornerRadius: 1)
                                    .fill(Color.white.opacity(isHovering ? 1.0 : 0.8))
                                    .frame(width: 3, height: 8)
                                    .offset(x: 21.5)
                                
                                // 电池电量填充
                                RoundedRectangle(cornerRadius: 1)
                                    .fill(batteryColor)
                                    .frame(width: max(4, CGFloat(batteryLevel) * 34), height: 16)
                                    .offset(x: CGFloat(batteryLevel - 1) * 17)
                                
                                // 充电图标
                                if isCharging {
                                    Image(systemName: "bolt.fill")
                                        .font(.system(size: 8, weight: .bold))
                                        .foregroundColor(.white)
                                        .scaleEffect(isHovering ? 1.3 : 1.0)
                                }
                            }
                            .scaleEffect(isHovering ? 1.1 : 1.0)
                            
                            // 百分比显示
                            Text("\(Int(batteryLevel * 100))%")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.white)
                                .scaleEffect(isHovering ? 1.1 : 1.0)
                        }
                        
                        // 状态文字
                        Text(batteryStatusText)
                            .font(.system(size: 10))
                            .foregroundColor(isHovering ? .white : .white.opacity(0.8))
                    }
                } else {
                    // 无电池状态
                    VStack(spacing: 6) {
                        Image(systemName: "powerplug")
                            .font(.system(size: 24))
                            .foregroundColor(isHovering ? .blue : .gray)
                            .scaleEffect(isHovering ? 1.2 : 1.0)
                        
                        Text("电源适配器")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.white)
                            .scaleEffect(isHovering ? 1.05 : 1.0)
                        
                        Text("未检测到电池")
                            .font(.system(size: 10))
                            .foregroundColor(isHovering ? .white : .white.opacity(0.7))
                    }
                }
                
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
                    .stroke(isHovering ? Color.blue.opacity(0.6) : Color.white.opacity(0.2), lineWidth: isHovering ? 2 : 1)
            )
            .scaleEffect(isPressed ? 0.95 : (isHovering ? 1.02 : 1.0))
            .shadow(color: glowEffect ? .blue.opacity(0.3) : (isHovering ? .blue.opacity(0.2) : .clear), radius: isHovering ? 8 : 5)
        }
        .buttonStyle(PlainButtonStyle())
        .onHover { hovering in
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                isHovering = hovering
            }
        }
        .onAppear {
            updateBatteryInfo()
        }
    }
    
    private var batteryColor: Color {
        switch batteryLevel {
        case 0.0...0.2: return .red
        case 0.2...0.5: return .orange
        default: return .green
        }
    }
    
    private func refreshBatteryInfo() {
        // 点击动画
        withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) {
            isPressed = true
            glowEffect = true
        }
        
        // 刷新电池信息
        updateBatteryInfo()
        
        // 恢复动画
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                isPressed = false
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            withAnimation(.easeOut(duration: 0.3)) {
                glowEffect = false
            }
        }
    }
    
    private func updateBatteryInfo() {
        // ... 保持原有的电池检测代码不变 ...
    }
    
    private func updateStatusText() {
        // ... 保持原有的状态文字更新代码不变 ...
    }
    
    private func setupMockBatteryData() {
        // ... 保持原有的模拟数据代码不变 ...
    }
}
