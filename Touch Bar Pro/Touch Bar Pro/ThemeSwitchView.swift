
//主题图标UI

import SwiftUI

struct ThemeSwitchView: View {
    @State private var isPressed = false
    @State private var rotation = 0.0
    @State private var glowEffect = false
    @State private var isHovering = false
    @State private var continuousRotation = false
    
    var body: some View {
        Button(action: {
            // 点击动画序列
            withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) {
                isPressed = true
                glowEffect = true
            }
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                rotation += 360
            }
            
            print("主题切换按钮被点击")
            
            // 恢复状态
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
        }) {
            VStack(spacing: 8) {
                HStack {
                    Image(systemName: "paintbrush.fill")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(isHovering ? .orange.opacity(0.9) : .orange)
                        .rotationEffect(.degrees(rotation))
                        .scaleEffect(isHovering ? 1.3 : 1.0)
                    
                    Text("主题切换")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.white)
                    
                    Spacer()
                }
                .padding(.horizontal, 8)
                
                VStack(spacing: 6) {
                    ZStack {
                        Circle()
                            .fill(Color.orange.opacity(isHovering ? 0.3 : 0.2))
                            .frame(width: 40, height: 40)
                            .scaleEffect(glowEffect ? 1.1 : (isHovering ? 1.2 : 1.0))
                        
                        Image(systemName: "paintbrush")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(isHovering ? .white : .orange)
                            .rotationEffect(.degrees(continuousRotation ? 360 : 0))
                    }
                    
                    Text("默认主题")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.white)
                        .scaleEffect(isHovering ? 1.05 : 1.0)
                    
                    Text("点击切换")
                        .font(.system(size: 9))
                        .foregroundColor(isHovering ? .white.opacity(0.9) : .white.opacity(0.7))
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
                    .stroke(isHovering ? Color.orange.opacity(0.6) : Color.white.opacity(0.2), lineWidth: isHovering ? 2 : 1)
            )
            .scaleEffect(isPressed ? 0.95 : (isHovering ? 1.02 : 1.0))
            .shadow(color: glowEffect ? .orange.opacity(0.3) : (isHovering ? .orange.opacity(0.2) : .clear), radius: isHovering ? 12 : 8)
        }
        .buttonStyle(PlainButtonStyle())
        .onHover { hovering in
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                isHovering = hovering
            }
            
            // 悬停时持续旋转
            if hovering {
                withAnimation(.linear(duration: 4).repeatForever(autoreverses: false)) {
                    continuousRotation = true
                }
            } else {
                withAnimation(.easeOut(duration: 0.5)) {
                    continuousRotation = false
                }
            }
        }
    }
}
