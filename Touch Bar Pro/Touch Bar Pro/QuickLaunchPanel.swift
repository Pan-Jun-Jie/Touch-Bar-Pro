//
//  QuickLaunchPanel.swift
//  Touch Bar Pro
//
//  Created by mac on 2026/1/11.
//

import SwiftUI

struct QuickLaunchPanel: View {
    var body: some View {
        VStack(spacing: 10) {
            // Safari浏览器按钮
            AppButtonView(systemImageName: "safari", appName: "Safari浏览器") {
                AppLauncherService.shared.launchSafari()
            }
            
            // FaceTime通话按钮
            AppButtonView(systemImageName: "video.circle.fill", appName: "FaceTime通话") {
                AppLauncherService.shared.launchFaceTime()
            }
            
            // iMessage按钮
            AppButtonView(systemImageName: "message.fill", appName: "iMessage") {
                AppLauncherService.shared.launchiMessage()
            }
            
            // App Store按钮
            AppButtonView(systemImageName: "square.and.arrow.down.fill", appName: "App Store") {
                AppLauncherService.shared.launchAppStore()
            }
        }
        .padding(8)
        .background(Color(.sRGB, white: 0.15, opacity: 0.8))
        .cornerRadius(12)
    }
}
