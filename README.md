# Touch Bar Pro

该项目由淘宝：Geek社区企业店开发 专为 DS16白牌双屏笔记本黑苹果设计的Touch Bar Pro 项目目前存在一些问题

1.关机按钮不起作用（无伤大雅）

2.主题切换功能暂未完善


<img width="1920" height="468" alt="QQ_1768374092821" src="https://github.com/user-attachments/assets/112db0c6-69e1-4032-bf8e-1483ec3f91c8" />


<p align="center">
  
  
  
  
</p>

<p align="center">
  <strong>🎯 专业的 macOS Touch Bar 控制面板 - 系统监控、快速启动、硬件控制一体化解决方案 专为DS16白牌双屏笔记本开发</strong>
</p>

<p align="center">
  
</p>

## ✨ 特性亮点

### 🎨 **豪华视觉设计**
- **渐变背景**：深色主题配合多层渐变效果，专业美观
- **动态动画**：弹簧动画、悬停效果、点击反馈，交互流畅
- **粒子效果**：浮动粒子、光晕脉冲、波纹扩散，视觉震撼
- **颜色编码**：状态可视化颜色提示系统（绿=正常，黄=警告，红=异常）

### ⚡ **实时系统监控**
| 监控模块 | 功能描述 | 实时显示 |
|----------|----------|----------|
| **CPU 状态监控** | 处理器使用率实时监控 | 波形图 + 百分比显示 |
| **内存使用监控** | 内存占用情况分析 | 使用量/总量可视化 |
| **电池状态监控** | 电量与充电状态监测 | 百分比 + 预估时间 |

### 🌐 **智能网络管理**
| 网络类型 | 状态显示 | 
|----------|----------|----------|
| **有线网络状态** | 一键打开网络设置 |
| **Wi-Fi 状态**  | Wi-Fi 设置快速直达 |
| **蓝牙设备管理** | 蓝牙设置一键访问 |
| **网络设置集成**  | 系统偏好设置直达 |

### 🔊 **多媒体控制中心**
| 控制类型 | 功能描述 | 特色功能 |
|----------|----------|----------|
| **亮度精确控制** | 屏幕亮度平滑调节 | 
| **音量智能调节** | 系统音量精细控制 | 实时反馈，动画效果 |
| **截屏录屏工具** | 快速截图和屏幕录制 |

### 🚀 **高效启动面板**
| 应用分类 | 包含应用 | 快速启动 |
|----------|----------|----------|
| **系统工具** | Safari、FaceTime、信息、App Store | 系统应用秒开 |
| **开发工具** | 终端、GitHub、Xcode、iTerm | 开发者效率工具集 |
| **社交应用** | 微信、QQ、抖音| 社交软件快速访问 |
| **实用工具** | 备忘录、活动监视器、计算器、日历 | 日常工具一站式 |

## 🛠️ 技术架构

### **核心技术栈**
swift

// 现代化技术栈
SwiftUI 4.0: 声明式UI框架，现代化开发体验
Swift 5.7: 类型安全，高性能编译
AppKit 集成: 深度 macOS 系统集成
Combine 框架: 响应式数据流处理
Swift Concurrency: 异步编程最佳实践
### **系统集成能力**
swift

// 硬件控制层

SystemControl.setBrightness(Float)  // 屏幕亮度控制

SystemControl.setVolume(Float)     // 系统音量控制

SystemControl.setBluetooth(Bool)   // 蓝牙开关控制

// 系统监控层

SystemMonitor.getCPUUsage() -> Float       // CPU 使用率

SystemMonitor.getMemoryUsage() -> MemoryInfo // 内存信息

SystemMonitor.getBatteryStatus() -> BatteryInfo // 电池状态

// 网络服务层

NetworkService.getEthernetStatus() -> NetworkStatus

NetworkService.getWifiInfo() -> WifiInfo

NetworkService.getBluetoothStatus() -> BluetoothStatus
## 📦 安装指南

### **系统要求**
- **操作系统**: macOS 12.0 Monterey 或更高版本
- **开发工具**: Xcode 14.0 或更高版本
- **Swift 版本**: Swift 5.7 或更高版本
- **硬件要求**: 支持 Touch Bar 的 MacBook Pro

### **快速开始**
bash

1. 克隆项目到本地

git clone https://github.com/Pan-Jun-Jie/Touch-Bar-Pro.git

2. 进入项目目录

cd Touch-Bar-Pro

3. 打开 Xcode 项目

open Touch\ Bar\ Pro.xcodeproj

4. 配置开发者证书（如需发布）

5. 编译运行 (Command + R)
### **依赖管理**
本项目为纯 Swift 实现，无需额外依赖包管理，开箱即用。

## 🎯 使用说明

### **基础操作指南**
1. **模块点击**：直接点击对应功能模块执行操作
2. **滑块调节**：拖动亮度/音量滑块进行精细调节
3. **悬停交互**：鼠标悬停查看详细状态信息
4. **右键菜单**：右键点击模块快速访问设置选项
5. **键盘快捷键**：支持全局快捷键快速访问

### **高级功能使用**
- **自定义布局**：拖拽模块进行个性化排列布局
- **主题切换**：支持深色/浅色主题自动切换
- **数据导出**：系统状态数据导出功能
- **通知中心**：重要系统事件通知提醒

## 🎨 UI/UX 设计理念

### **设计原则**
swift

// 一致性设计
统一的视觉语言和交互模式
一致的动画时长和缓动函数
// 可用性优先
直观的操作反馈和状态指示
明确的信息层级和视觉权重
// 美学追求
精致的微交互和动画细节
和谐的色彩搭配和空间布局
### **动画系统设计**
| 动画类型 | 应用场景 | 技术实现 |
|----------|----------|----------|
| **弹簧动画** | 按钮点击、状态切换 | `.spring(response: 0.3, dampingFraction: 0.7)` |
| **缓动动画** | 页面过渡、显示隐藏 | `.easeInOut(duration: 0.3)` |
| **关键帧动画** | 复杂序列动画 | 自定义 Animation 时序 |
| **粒子动画** | 特效展示、状态提示 | 几何图形变换组合 |

## 📱 模块详解

### **亮度控制模块**
swift

struct BrightnessControl: View {

@AppStorage("lastBrightness") private var savedBrightness: Double = 0.5

@State private var brightness: Float = 0.5

@State private var isDragging: Bool = false
// 特色功能：
// - 紫色渐变滑轨设计
// - 白色自定义滑块
// - 实时系统亮度调节
// - 触觉震动反馈
// - 平滑动画过渡
### **网络状态模块**
swift

struct NetworkStatus: View {

@State private var ethernetConnected: Bool = false

@State private var wifiStrength: Int = 0

@State private var bluetoothEnabled: Bool = false
// 特色功能：
// - 多网络类型状态监控
// - 实时连接质量显示
// - 一键网络设置直达
// - 智能状态颜色编码
## 🔧 开发指南

### **项目结构**
Touch-Bar-Pro/

├── Sources/

│   ├── Modules/                 # 功能模块层

│   │   ├── System/

│   │   │   ├── BrightnessControl.swift

│   │   │   ├── VolumeControl.swift

│   │   │   └── SystemMonitor.swift

│   │   ├── Network/

│   │   │   ├── EthernetStatus.swift

│   │   │   ├── WifiStatus.swift

│   │   │   └── BluetoothStatus.swift

│   │   └── QuickLaunch/

│   │       ├── AppLauncher.swift

│   │       └── ShortcutManager.swift

│   ├── Services/               # 服务层

│   │   ├── SystemControl.swift

│   │   ├── NetworkService.swift

│   │   └── DataPersistence.swift

│   ├── Views/                  # 视图组件层

│   │   ├── Components/

│   │   │   ├── CustomSlider.swift

│   │   │   ├── StatusIndicator.swift

│   │   │   └── AnimatedButton.swift

│   │   └── Layouts/

│   │       ├── MainLayout.swift

│   │       └── AdaptiveLayout.swift

│   └── Utilities/              # 工具类

│       ├── Extensions.swift

│       ├── Constants.swift

│       └── Loggers.swift

├── Resources/                 # 资源文件

│   ├── Assets.xcassets

│   ├── Sounds/

│   └── Localization/

└── Documentation/            # 文档

├── API/

├── Guides/

└── Examples/
### **扩展开发示例**
swift

// 添加新功能模块示例

struct CustomModule: View {

let icon: String

let title: String

let action: () -> Void
var body: some View {
    BaseModuleView(
        icon: icon,
        title: title,
        action: action
    )
    .modifier(CustomAnimationModifier())
}
// 自定义动画修饰器

struct CustomAnimationModifier: ViewModifier {

@State private var isHovered = false
func body(content: Content) -> some View {
    content
        .scaleEffect(isHovered ? 1.05 : 1.0)
        .animation(.spring(response: 0.3), value: isHovered)
        .onHover { hovering in
            isHovered = hovering
        }
}
## 🤝 贡献指南

我们热烈欢迎各种形式的贡献！请阅读以下指南以确保顺畅的协作体验。

### **代码贡献流程**
1. **Fork 本仓库**到您的 GitHub 账户
2. **创建特性分支** (`git checkout -b feature/AmazingFeature`)
3. **提交更改** (`git commit -m 'Add some AmazingFeature'`)
4. **推送到分支** (`git push origin feature/AmazingFeature`)
5. **开启 Pull Request**

### **问题反馈类型**
- 🐛 [报告 Bug](https://github.com/Pan-Jun-Jie/Touch-Bar-Pro/issues) - 程序错误或异常行为
- 💡 [功能请求](https://github.com/Pan-Jun-Jie/Touch-Bar-Pro/issues) - 新功能建议和改进想法
- 📚 [文档改进](https://github.com/Pan-Jun-Jie/Touch-Bar-Pro/issues) - 文档修正和补充
- 🔧 [代码优化](https://github.com/Pan-Jun-Jie/Touch-Bar-Pro/issues) - 性能优化和代码重构

### **开发规范**
- 遵循 Swift API 设计指南
- 使用有意义的变量和函数命名
- 添加必要的代码注释和文档
- 编写单元测试覆盖核心功能
- 确保代码通过 SwiftLint 检查

## 📊 项目统计

| 指标 | 数量 | 说明 |
|------|------|------|
| **代码行数** | 5,000+ | Swift 源代码总行数 |
| **功能模块** | 20+ | 独立功能组件数量 |
| **UI 组件** | 50+ | 可复用视图组件 |
| **动画效果** | 15+ | 不同类型的交互动画 |
| **系统集成** | 10+ | macOS 系统API集成 |

## 📄 许可证

本项目采用 **MIT 许可证** - 查看 [LICENSE](LICENSE) 文件了解详情。

**MIT 许可证特点**：
- ✅ 允许商业使用
- ✅ 允许修改和分发
- ✅ 允许私人使用
- ✅ 提供无担保条款

## 🙏 致谢

### **技术栈致谢**

- [淘宝店铺) Geek社区企业店 - 提供代码技术支持以及全程指导开发


### **贡献者**
感谢所有为这个项目做出贡献的开发者！特别感谢：淘宝  Geek社区企业店

- **代码贡献者**：淘宝：Geek社区企业店


### **灵感来源**
- macOS 系统原生设计语言
- 现代桌面应用交互模式
- 效率工具的最佳实践

---

<div align="center">

## 🚀 立即开始使用

**如果这个项目对您有帮助，请给个 ⭐️ 支持一下！**

[📖 使用文档](https://github.com/Pan-Jun-Jie/Touch-Bar-Pro/wiki) • 
[🐛 问题反馈](https://github.com/Pan-Jun-Jie/Touch-Bar-Pro/issues) • 
[🔄 更新日志](CHANGELOG.md) • 
[💬 讨论区](https://github.com/Pan-Jun-Jie/Touch-Bar-Pro/discussions)

---

**Touch Bar Pro** - 让您的 Touch Bar 发挥最大价值！ 💻✨

</div>
