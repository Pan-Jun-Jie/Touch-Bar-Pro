//
//  VolumeControl.swift
//  Touch Bar Pro
//
//  Created by mac on 2026/1/10.
//

import SwiftUI

struct VolumeControl: View {
    @AppStorage("lastVolume") private var savedVolume: Double = 0.5
    @State private var volume: Float = 0.5
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: volume > 0.1 ? "speaker.wave.2.fill" : "speaker.slash.fill")
                .font(.system(size: 20))
                .foregroundColor(.yellow)
            
            Text("音量")
                .font(.system(size: 12))
                .foregroundColor(.white)
            
            Slider(value: $volume, in: 0...1, step: 0.05)
                .accentColor(.white)
                .onChange(of: volume) { newValue in
                    SystemControl.setVolume(newValue)
                    savedVolume = Double(newValue) // 保存到UserDefaults
                    // 触觉反馈
                    NSHapticFeedbackManager.defaultPerformer.perform(.generic, performanceTime: .now)
                }
                .onAppear {
                    // 应用启动时恢复保存的音量值
                    volume = Float(savedVolume)
                    SystemControl.setVolume(volume)
                }
        }
        .padding(12)
        .frame(width: 240, height: 88)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(Color(.sRGB, white: 0.15, opacity: 0.9))
                .shadow(color: .black.opacity(0.3), radius: 5, x: 0, y: 2)
        )
        .cornerRadius(8)
    }
}
