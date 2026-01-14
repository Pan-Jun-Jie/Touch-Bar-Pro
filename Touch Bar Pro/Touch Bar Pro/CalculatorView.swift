//
//  CalculatorView.swift
//  Touch Bar Pro
//
//  Created by mac on 2026/1/13.
//

import SwiftUI
import AppKit

struct CalculatorView: View {
    @State private var displayText = "0"
    @State private var previousNumber: Double = 0
    @State private var currentNumber: Double = 0
    @State private var currentOperator: String = ""
    @State private var isNewNumber = true
    @State private var lastOperation: String = ""
    
    let buttonLayout = [
        ["7", "8", "9", "÷"],
        ["4", "5", "6", "×"],
        ["1", "2", "3", "-"],
        [".", "0", "C", "+"]
    ]
    
    var body: some View {
        VStack(spacing: 16) {
            // 标题区域
            HStack {
                HStack(spacing: 6) {
                    Image(systemName: "function")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.orange)
                        .symbolEffect(.bounce, value: lastOperation)
                    
                    Text("计算器")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.white.opacity(0.9))
                }
                
                Spacer()
                
                // 操作指示器
                if !lastOperation.isEmpty {
                    Text(lastOperation)
                        .font(.system(size: 10, weight: .medium))
                        .foregroundColor(.orange.opacity(0.8))
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Color.orange.opacity(0.2))
                        .cornerRadius(4)
                }
            }
            .padding(.horizontal, 12)
            
            // 显示区域 - 增强视觉效果
            ZStack {
                // 背景光晕效果
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.black.opacity(0.9))
                    .shadow(color: .blue.opacity(0.3), radius: 2, x: 0, y: 1)
                
                // 显示文本
                HStack {
                    Spacer()
                    Text(displayText)
                        .font(.system(size: 28, weight: .light, design: .monospaced))
                        .foregroundColor(.white)
                        .lineLimit(1)
                        .minimumScaleFactor(0.5)
                        .padding(.horizontal, 16)
                }
            }
            .frame(height: 60)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(LinearGradient(
                        gradient: Gradient(colors: [.white.opacity(0.3), .white.opacity(0.1)]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ), lineWidth: 1)
            )
            
            // 按钮区域
            VStack(spacing: 8) {
                ForEach(buttonLayout, id: \.self) { row in
                    HStack(spacing: 8) {
                        ForEach(row, id: \.self) { button in
                            CalculatorButton(
                                title: button,
                                action: {
                                    withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                                        self.buttonTapped(button)
                                    }
                                }
                            )
                        }
                    }
                }
                
                // 等号按钮 - 特殊效果
                CalculatorButton(
                    title: "=",
                    isEquals: true,
                    action: {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                            self.performCalculation()
                        }
                    }
                )
                .frame(height: 55)
                .shadow(color: .orange.opacity(0.4), radius: 3, x: 0, y: 2)
            }
        }
        .padding(16)
        .frame(width: 400, height: 440)
        .background(
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(NSColor(white: 0.12, alpha: 0.95)),
                    Color(NSColor(white: 0.18, alpha: 0.95))
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(
                    LinearGradient(
                        gradient: Gradient(colors: [.white.opacity(0.2), .white.opacity(0.05)]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
        .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)
    }
    
    private func buttonTapped(_ button: String) {
        // 触觉反馈（如果支持）
        NSHapticFeedbackManager.defaultPerformer.perform(.levelChange, performanceTime: .now)
        
        switch button {
        case "0"..."9":
            handleNumberInput(button)
            
        case ".":
            handleDecimalInput()
            
        case "C":
            handleClear()
            
        case "+", "-", "×", "÷":
            handleOperator(button)
            
        case "=":
            performCalculation()
            
        default:
            break
        }
        
        // 更新最后操作显示
        updateLastOperation(button)
    }
    
    private func handleNumberInput(_ number: String) {
        if isNewNumber {
            displayText = number
            isNewNumber = false
        } else {
            if displayText == "0" {
                displayText = number
            } else if displayText.count < 12 { // 限制输入长度
                displayText += number
            }
        }
        currentNumber = Double(displayText) ?? 0
    }
    
    private func handleDecimalInput() {
        if !displayText.contains(".") {
            if isNewNumber {
                displayText = "0."
                isNewNumber = false
            } else {
                displayText += "."
            }
        }
    }
    
    private func handleClear() {
        withAnimation(.easeInOut(duration: 0.2)) {
            displayText = "0"
            previousNumber = 0
            currentNumber = 0
            currentOperator = ""
            isNewNumber = true
            lastOperation = "已清除"
        }
        
        // 清除提示延时消失
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            withAnimation(.easeInOut(duration: 0.3)) {
                lastOperation = ""
            }
        }
    }
    
    private func handleOperator(_ op: String) {
        if !currentOperator.isEmpty {
            performCalculation()
        }
        previousNumber = currentNumber
        currentOperator = op
        isNewNumber = true
    }
    
    private func performCalculation() {
        guard !currentOperator.isEmpty else { return }
        
        let result: Double
        switch currentOperator {
        case "+": result = previousNumber + currentNumber
        case "-": result = previousNumber - currentNumber
        case "×": result = previousNumber * currentNumber
        case "÷": result = currentNumber != 0 ? previousNumber / currentNumber : 0
        default: result = currentNumber
        }
        
        // 动画效果
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            updateDisplay(result)
        }
        
        currentNumber = result
        currentOperator = ""
        isNewNumber = true
    }
    
    private func updateDisplay(_ result: Double) {
        if result == floor(result) {
            displayText = String(format: "%.0f", result)
        } else {
            displayText = String(format: "%.6f", result)
            // 去除尾随零
            if let dotRange = displayText.range(of: ".") {
                var trimmed = displayText
                while trimmed.last == "0" {
                    trimmed.removeLast()
                }
                if trimmed.last == "." {
                    trimmed.removeLast()
                }
                displayText = trimmed
            }
        }
    }
    
    private func updateLastOperation(_ button: String) {
        switch button {
        case "0"..."9", ".":
            lastOperation = "输入"
        case "C":
            lastOperation = "清除"
        case "+", "-", "×", "÷":
            lastOperation = "运算"
        case "=":
            lastOperation = "结果"
        default:
            lastOperation = ""
        }
    }
}

// 增强的计算器按钮组件
struct CalculatorButton: View {
    let title: String
    var isEquals: Bool = false
    let action: () -> Void
    @State private var isPressed = false
    @State private var glowEffect = false
    
    var body: some View {
        Button(action: {
            // 按下动画
            withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) {
                isPressed = true
                glowEffect = true
            }
            
            // 执行操作
            action()
            
            // 释放动画
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                    isPressed = false
                }
            }
            
            // 光晕效果消失
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                withAnimation(.easeOut(duration: 0.3)) {
                    glowEffect = false
                }
            }
        }) {
            ZStack {
                // 背景光晕效果
                if glowEffect {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(glowColor.opacity(0.3))
                        .scaleEffect(1.1)
                        .blur(radius: 4)
                }
                
                // 主按钮
                RoundedRectangle(cornerRadius: 8)
                    .fill(backgroundColor)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(borderColor, lineWidth: 1)
                    )
                    .scaleEffect(isPressed ? 0.92 : 1.0)
                
                // 按钮文字
                Text(title)
                    .font(.system(size: title.count > 1 ? 18 : 20, weight: .medium, design: .rounded))
                    .foregroundColor(textColor)
                    .shadow(color: .black.opacity(0.3), radius: 1, x: 0, y: 1)
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private var backgroundColor: Color {
        if isEquals {
            return Color.orange
        }
        
        switch title {
        case "0"..."9", ".":
            return Color(NSColor(white: 0.25, alpha: 0.9))
        case "C":
            return Color.red
        case "+", "-", "×", "÷":
            return Color.blue
        default:
            return Color(NSColor(white: 0.3, alpha: 0.9))
        }
    }
    
    private var borderColor: Color {
        if isEquals {
            return Color.orange.opacity(0.5)
        }
        return Color.white.opacity(0.2)
    }
    
    private var textColor: Color {
        if isEquals {
            return .white
        }
        return .white
    }
    
    private var glowColor: Color {
        if isEquals {
            return .orange
        }
        
        switch title {
        case "C":
            return .red
        case "+", "-", "×", "÷":
            return .blue
        default:
            return .white
        }
    }
}
