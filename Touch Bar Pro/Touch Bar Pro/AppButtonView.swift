
//按钮UI效果

import SwiftUI

struct AppButtonView: View {
    let systemImageName: String
    let appName: String
    let action: () -> Void
    
    // 控制悬停状态和点击状态
    @State private var isHovering = false
    @State private var isPressed = false
    
    var body: some View {
        Button(action: {
            // 点击动画
            withAnimation(.interactiveSpring(response: 0.2, dampingFraction: 0.6)) {
                isPressed = true
            }
            // 执行动作
            action()
            // 恢复按压状态
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.spring()) {
                    isPressed = false
                }
            }
        }) {
            VStack(spacing: 6) {
                Image(systemName: systemImageName)
                    .font(.system(size: 24))
                    .foregroundColor(isHovering ? .green : .white) // 悬停时图标变绿
                    .scaleEffect(isHovering ? 1.1 : 1.0) // 悬停时轻微放大
                
                Text(appName)
                    .font(.system(size: 10))
                    .foregroundColor(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.white.opacity(isHovering ? 0.15 : 0.1)) // 悬停时背景高亮
            )
            .overlay( // 添加圆角边框
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.white.opacity(0.3), lineWidth: 1) // 边框颜色和粗细
            )
            .scaleEffect(isPressed ? 0.95 : 1.0) // 点击时缩放
        }
        .buttonStyle(PlainButtonStyle()) // 使用无样式按钮，自定义外观
        .onHover { hovering in
            // 悬停动画，带有弹性效果
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                isHovering = hovering
            }
        }
    }
}
