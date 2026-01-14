//
//  BrightnessControl.swift
//  Touch Bar Pro
//  亮度控制模块 - 简化可靠版本
//  Created by mac on 2026/1/10.
//

import SwiftUI  // 导入SwiftUI框架，用于构建用户界面

struct BrightnessControl: View {  // 定义一个名为BrightnessControl的结构体，遵循View协议
    @AppStorage("lastBrightness") private var savedBrightness: Double = 0.5  // 使用AppStorage持久化存储亮度值，键为"lastBrightness"，默认值0.5
    @State private var brightness: Float = 0.5  // 状态变量，存储当前亮度值，范围0-1，默认0.5
    
    var body: some View {  // 必需的body属性，返回要显示的视图内容
        VStack(spacing: 8) {  // 垂直堆栈布局，内部元素间距为8点
            Image(systemName: "sun.max.fill")  // 系统图标：太阳图标
                .font(.system(size: 20))  // 设置图标字体大小为20点
                .foregroundColor(.yellow)  // 设置图标颜色为黄色
            
            Text("亮度")  // 显示"亮度"文字
                .font(.system(size: 12))  // 设置文字字体大小为12点
                .foregroundColor(.white)  // 设置文字颜色为白色
            
            // 使用原生Slider但自定义样式
            Slider(value: $brightness, in: 0...1, step: 0.05)  // 滑块控件，绑定brightness变量，范围0-1，步长0.05
                .accentColor(.purple)  // 设置滑轨颜色为紫色
                .controlSize(.small)  // 使用小尺寸控件
                .onChange(of: brightness) { newValue in  // 监听brightness值的变化
                    SystemControl.setBrightness(newValue)  // 调用系统控制设置亮度
                    savedBrightness = Double(newValue)  // 将新亮度值保存到持久化存储
                    NSHapticFeedbackManager.defaultPerformer.perform(.levelChange, performanceTime: .now)  // 触觉反馈
                }
                .onAppear {  // 视图出现时的回调
                    brightness = Float(savedBrightness)  // 从持久化存储加载保存的亮度值
                    SystemControl.setBrightness(brightness)  // 设置系统亮度
                }
        }
        .padding(12)  // 设置内边距为12点
        .frame(width: 240, height: 88)  // 设置固定尺寸：宽度240点，高度88点
        .background(  // 设置背景
            RoundedRectangle(cornerRadius: 10)  // 圆角矩形，圆角半径为10点
                .fill(Color(.sRGB, white: 0.15, opacity: 0.9))  // 填充深灰色背景，不透明度90%
        )
    }
}
