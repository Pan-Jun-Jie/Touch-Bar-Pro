//
//  EthernetStatus.swift
//  Touch Bar Pro
//  有线网络模块
//  Created by mac on 2026/1/10.
//

import SwiftUI

struct EthernetStatus: View {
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
            // 打开网络设置
            AppLauncherService.shared.openNetworkSettings()
        }) {
            VStack(spacing: 8) {
                Image(systemName: "cable.connector")
                    .font(.system(size: 24))
                    .foregroundColor(.gray)
                    .scaleEffect(isPressed ? 0.9 : isHovered ? 1.1 : 1.0)
                    .symbolEffect(.bounce, value: isHovered)
                
                Text("有线网络")
                    .font(.system(size: 12))
                    .foregroundColor(.white)
                    .scaleEffect(isHovered ? 1.05 : 1.0)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(isHovered ? Color.gray.opacity(0.2) : Color.clear)
                    .scaleEffect(isPressed ? 0.95 : 1.0)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(isHovered ? Color.gray.opacity(0.5) : Color.clear, lineWidth: 2)
            )
        }
        .buttonStyle(PlainButtonStyle())
        .onHover { hovering in
            withAnimation(.easeInOut(duration: 0.3)) {
                isHovered = hovering
            }
        }
        .scaleEffect(isPressed ? 0.98 : 1.0)
    }
}
