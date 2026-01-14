//
//  DateTimeView.swift
//  Touch Bar Pro
//
//  Created by mac on 2026/1/13.
//

import SwiftUI
import Combine

struct DateTimeView: View {
    @State private var currentTime = Date()
    @State private var seconds: Double = 0
    @State private var isPressed = false
    @State private var pulseEffect = false
    @State private var isHovering = false
    
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) {
                isPressed = true
                pulseEffect = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                    isPressed = false
                }
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                pulseEffect = false
            }
        }) {
            VStack(spacing: 8) {
                // 标题
                HStack {
                    Image(systemName: "clock")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(isHovering ? .cyan : .blue)
                        .symbolEffect(.bounce, value: pulseEffect)
                        .scaleEffect(isHovering ? 1.2 : 1.0)
                    
                    Text("时间日期")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.white)
                    
                    Spacer()
                }
                .padding(.horizontal, 8)
                
                HStack(spacing: 15) {
                    // 圆形秒数进度条
                    ZStack {
                        Circle()
                            .stroke(Color.white.opacity(isHovering ? 0.3 : 0.2), lineWidth: 4)
                            .frame(width: 50, height: 50)
                        
                        Circle()
                            .trim(from: 0, to: CGFloat(seconds)/60)
                            .stroke(style: StrokeStyle(lineWidth: 4, lineCap: .round))
                            .fill(LinearGradient(
                                gradient: Gradient(colors: isHovering ? [.cyan, .blue] : [.blue, .purple]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ))
                            .rotationEffect(.degrees(-90))
                            .frame(width: 50, height: 50)
                        
                        Text("\(Int(seconds))")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.white)
                            .scaleEffect(isHovering ? 1.1 : 1.0)
                    }
                    .scaleEffect(isHovering ? 1.1 : 1.0)
                    
                    // 日期时间显示
                    VStack(alignment: .leading, spacing: 4) {
                        Text(currentTime, style: .date)
                            .font(.system(size: 12))
                            .foregroundColor(isHovering ? .white : .white.opacity(0.9))
                        
                        Text(currentTime, style: .time)
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.white)
                            .scaleEffect(isHovering ? 1.05 : 1.0)
                        
                        Text("精确到秒")
                            .font(.system(size: 10))
                            .foregroundColor(isHovering ? .white.opacity(0.8) : .white.opacity(0.6))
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
                    .stroke(isHovering ? Color.cyan.opacity(0.6) : Color.white.opacity(0.2), lineWidth: isHovering ? 2 : 1)
            )
            .scaleEffect(isPressed ? 0.95 : (isHovering ? 1.02 : 1.0))
            .shadow(color: isHovering ? .cyan.opacity(0.2) : .clear, radius: 8)
        }
        .buttonStyle(PlainButtonStyle())
        .onHover { hovering in
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                isHovering = hovering
            }
        }
        .onReceive(timer) { input in
            updateTime(input)
        }
    }
    
    private func updateTime(_ date: Date) {
        currentTime = date
        let calendar = Calendar.current
        seconds = Double(calendar.component(.second, from: date))
    }
}
