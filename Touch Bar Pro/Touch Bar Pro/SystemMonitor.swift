//
//  SystemMonitor.swift
//  Touch Bar Pro
//
//  Created by mac on 2026/1/10.
//

import Foundation
import Combine
import Darwin

class SystemMonitor: ObservableObject {
    static let shared = SystemMonitor()
    
    @Published var cpuUsage: Double = 0.0
    @Published var memoryUsage: Double = 0.0
    @Published var memoryInfo: String = ""
    
    // CPU型号信息
    @Published var cpuModel: String = "未知CPU"
    @Published var cpuArchitecture: String = "未知架构"
    @Published var cpuInfo: String = "CPU: --"
    
    // 新增：内存频率信息
    @Published var memoryFrequency: Double = 0.0
    @Published var memoryType: String = "未知类型"
    @Published var memorySpeedInfo: String = "频率: -- MHz"
    @Published var memoryTypeInfo: String = "类型: --"
    
    private var timer: Timer?
    private var previousCpuTick: (user: UInt64, system: UInt64, idle: UInt64, nice: UInt64)? = nil
    
    private init() {
        // 初始化CPU和内存信息
        setupCPUModelInfo()
        setupMemoryInfo()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.startMonitoring()
        }
    }
    
    func startMonitoring() {
        stopMonitoring()
        
        timer = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) { [weak self] _ in
            self?.updateCPUUsage()
            self?.updateMemoryUsage()
        }
        
        // 立即更新数据
        updateCPUUsage()
        updateMemoryUsage()
    }
    
    func stopMonitoring() {
        timer?.invalidate()
        timer = nil
    }
    
    // MARK: - 内存信息初始化
    private func setupMemoryInfo() {
        // 获取内存频率和类型信息
        let frequency = getMemoryFrequency()
        let memoryType = getMemoryType()
        
        DispatchQueue.main.async {
            self.memoryFrequency = frequency
            self.memoryType = memoryType
            self.memorySpeedInfo = String(format: "频率: %.0f MHz", frequency)
            self.memoryTypeInfo = "类型: \(memoryType)"
        }
        
        print("✅ 内存信息初始化完成: \(memoryType) @ \(frequency) MHz")
    }
    
    // MARK: - 获取内存频率
    private func getMemoryFrequency() -> Double {
        // 方法1: 尝试通过sysctl获取内存频率
        var size = 0
        sysctlbyname("hw.memfrequency", nil, &size, nil, 0)
        
        if size > 0 {
            var frequency: Int64 = 0
            let result = sysctlbyname("hw.memfrequency", &frequency, &size, nil, 0)
            
            if result == 0 {
                let frequencyMHz = Double(frequency) / 1_000_000.0
                print("✅ 获取到内存频率: \(frequencyMHz) MHz")
                return frequencyMHz
            }
        }
        
        // 方法2: 备用方案 - 根据系统类型估算
        return getMemoryFrequencyFallback()
    }
    
    // MARK: - 获取内存类型
    private func getMemoryType() -> String {
        // 方法1: 尝试获取内存类型信息
        var size = 0
        sysctlbyname("hw.memorytype", nil, &size, nil, 0)
        
        if size > 0 {
            var memoryType = [CChar](repeating: 0, count: size)
            let result = sysctlbyname("hw.memorytype", &memoryType, &size, nil, 0)
            
            if result == 0 {
                let typeString = String(cString: memoryType)
                if !typeString.isEmpty {
                    return formatMemoryType(typeString)
                }
            }
        }
        
        // 方法2: 根据系统信息推断内存类型
        return getMemoryTypeFallback()
    }
    
    // MARK: - 格式化内存类型显示
    private func formatMemoryType(_ typeString: String) -> String {
        let lowercased = typeString.lowercased()
        
        if lowercased.contains("ddr5") || lowercased.contains("lpddr5") {
            return "LPDDR5"
        } else if lowercased.contains("ddr4") || lowercased.contains("lpddr4") {
            return "LPDDR4"
        } else if lowercased.contains("ddr3") {
            return "DDR3"
        } else if lowercased.contains("lpddr3") {
            return "LPDDR3"
        } else if lowercased.contains("unified") {
            return "Unified Memory"
        }
        
        return typeString
    }
    
    // MARK: - 内存频率备用方案
    private func getMemoryFrequencyFallback() -> Double {
        // 根据系统类型和CPU架构估算内存频率
        #if arch(arm64)
            // Apple Silicon Macs
            if cpuModel.contains("M3") {
                return 6400 // M3系列通常6400MHz
            } else if cpuModel.contains("M2") {
                return 6400 // M2系列通常6400MHz
            } else if cpuModel.contains("M1") {
                return 4266 // M1系列通常4266MHz
            }
            return 6400 // 默认Apple Silicon频率
        #else
            // Intel Macs
            if cpuModel.contains("i9") || cpuModel.contains("i7") {
                return 3200 // 高性能Intel处理器
            } else if cpuModel.contains("i5") {
                return 2666 // 主流Intel处理器
            }
            return 2400 // 默认Intel频率
        #endif
    }
    
    // MARK: - 内存类型备用方案
    private func getMemoryTypeFallback() -> String {
        #if arch(arm64)
            // Apple Silicon Macs
            if cpuModel.contains("M3") || cpuModel.contains("M2") {
                return "LPDDR5"
            } else if cpuModel.contains("M1") {
                return "LPDDR4"
            }
            return "Unified Memory"
        #else
            // Intel Macs
            if cpuModel.contains("i9") || cpuModel.contains("i7") {
                return "DDR4"
            }
            return "DDR3/DDR4"
        #endif
    }
    
    // MARK: - CPU型号信息初始化（保持原有代码）
    private func setupCPUModelInfo() {
        let modelInfo = getCPUModelInfo()
        let architectureInfo = getCPUArchitecture()
        
        DispatchQueue.main.async {
            self.cpuModel = modelInfo
            self.cpuArchitecture = architectureInfo
            self.cpuInfo = "\(modelInfo) (\(architectureInfo))"
        }
        
        print("✅ CPU信息初始化完成: \(modelInfo) - \(architectureInfo)")
    }
    
    private func getCPUModelInfo() -> String {
        var size = 0
        sysctlbyname("machdep.cpu.brand_string", nil, &size, nil, 0)
        
        if size > 0 {
            var cpuBrand = [CChar](repeating: 0, count: size)
            sysctlbyname("machdep.cpu.brand_string", &cpuBrand, &size, nil, 0)
            
            let brandString = String(cString: cpuBrand)
            if !brandString.isEmpty && brandString != "Unknown" {
                return formatCPUModel(brandString)
            }
        }
        
        return getCPUModelFallback()
    }
    
    private func formatCPUModel(_ modelString: String) -> String {
        let lowercased = modelString.lowercased()
        
        if lowercased.contains("apple") {
            if lowercased.contains("m3") {
                return lowercased.contains("pro") || lowercased.contains("max") ? "Apple M3 Pro/Max" : "Apple M3"
            } else if lowercased.contains("m2") {
                return lowercased.contains("pro") || lowercased.contains("max") ? "Apple M2 Pro/Max" : "Apple M2"
            } else if lowercased.contains("m1") {
                return lowercased.contains("pro") || lowercased.contains("max") ? "Apple M1 Pro/Max" : "Apple M1"
            }
            return "Apple Silicon"
        }
        else if lowercased.contains("intel") {
            if lowercased.contains("i9") {
                return "Intel Core i9"
            } else if lowercased.contains("i7") {
                return "Intel Core i7"
            } else if lowercased.contains("i5") {
                return "Intel Core i5"
            } else if lowercased.contains("i3") {
                return "Intel Core i3"
            }
            return "Intel Processor"
        }
        
        return modelString.count > 30 ? String(modelString.prefix(30)) + "..." : modelString
    }
    
    private func getCPUArchitecture() -> String {
        #if targetEnvironment(simulator)
            return "Simulator"
        #elseif arch(arm64)
            return "ARM64"
        #elseif arch(x86_64)
            return "x86_64"
        #else
            return "Unknown"
        #endif
    }
    
    private func getCPUModelFallback() -> String {
        let task = Process()
        task.launchPath = "/usr/sbin/system_profiler"
        task.arguments = ["SPHardwareDataType"]
        
        let pipe = Pipe()
        task.standardOutput = pipe
        
        do {
            try task.run()
            task.waitUntilExit()
            
            let data = pipe.fileHandleForReading.readDataToEndOfFile()
            if let output = String(data: data, encoding: .utf8) {
                return parseCPUModelFromSystemProfiler(output)
            }
        } catch {
            print("❌ 获取系统信息失败: \(error)")
        }
        
        return "Unknown CPU"
    }
    
    private func parseCPUModelFromSystemProfiler(_ output: String) -> String {
        let lines = output.components(separatedBy: .newlines)
        
        for line in lines {
            if line.contains("Chip") || line.contains("Processor") || line.contains("CPU") {
                let components = line.components(separatedBy: ":")
                if components.count > 1 {
                    let model = components[1].trimmingCharacters(in: .whitespaces)
                    if !model.isEmpty && model != "Unknown" {
                        return formatCPUModel(model)
                    }
                }
            }
        }
        
        return "Unknown CPU"
    }
    
    // MARK: - 原有的CPU使用率监控
    private func updateCPUUsage() {
        let cpuTicks = getCPUTicks()
        
        guard let previous = previousCpuTick else {
            previousCpuTick = cpuTicks
            return
        }
        
        let user = cpuTicks.user - previous.user
        let system = cpuTicks.system - previous.system
        let idle = cpuTicks.idle - previous.idle
        let nice = cpuTicks.nice - previous.nice
        
        let totalTicks = user + system + idle + nice
        guard totalTicks > 0 else {
            previousCpuTick = cpuTicks
            return
        }
        
        let usedTicks = user + system + nice
        let usage = Double(usedTicks) / Double(totalTicks) * 100.0
        
        DispatchQueue.main.async {
            self.cpuUsage = min(max(usage, 0.0), 100.0)
            self.previousCpuTick = cpuTicks
        }
    }
    
    private func getCPUTicks() -> (user: UInt64, system: UInt64, idle: UInt64, nice: UInt64) {
        var user: UInt64 = 0, system: UInt64 = 0, idle: UInt64 = 0, nice: UInt64 = 0
        
        let HOST_CPU_LOAD_INFO_COUNT = MemoryLayout<host_cpu_load_info_data_t>.size / MemoryLayout<integer_t>.size
        var count = mach_msg_type_number_t(HOST_CPU_LOAD_INFO_COUNT)
        var cpuLoadInfo = host_cpu_load_info_data_t()
        
        let result = withUnsafeMutablePointer(to: &cpuLoadInfo) {
            $0.withMemoryRebound(to: integer_t.self, capacity: Int(count)) {
                host_statistics(mach_host_self(), HOST_CPU_LOAD_INFO, $0, &count)
            }
        }
        
        if result == KERN_SUCCESS {
            user = UInt64(cpuLoadInfo.cpu_ticks.0)
            system = UInt64(cpuLoadInfo.cpu_ticks.1)
            idle = UInt64(cpuLoadInfo.cpu_ticks.2)
            nice = UInt64(cpuLoadInfo.cpu_ticks.3)
        }
        
        return (user, system, idle, nice)
    }
    
    // MARK: - 内存使用率监控
    private func updateMemoryUsage() {
        var vmStats = vm_statistics64()
        var count = mach_msg_type_number_t(MemoryLayout<vm_statistics64>.size) / mach_msg_type_number_t(MemoryLayout<integer_t>.size)
        
        let result = withUnsafeMutablePointer(to: &vmStats) {
            $0.withMemoryRebound(to: integer_t.self, capacity: Int(count)) {
                host_statistics64(mach_host_self(), HOST_VM_INFO64, $0, &count)
            }
        }
        
        if result == KERN_SUCCESS {
            let totalMemory = ProcessInfo.processInfo.physicalMemory
            let usedMemory = UInt64(vmStats.active_count + vmStats.inactive_count + vmStats.wire_count) * UInt64(vm_kernel_page_size)
            let usagePercentage = Double(usedMemory) / Double(totalMemory) * 100.0
            
            let memoryUsedGB = Double(usedMemory) / 1024 / 1024 / 1024
            let totalMemoryGB = Double(totalMemory) / 1024 / 1024 / 1024
            
            DispatchQueue.main.async {
                self.memoryUsage = min(max(usagePercentage, 0.0), 100.0)
                self.memoryInfo = String(format: "%.1f/%.1f GB", memoryUsedGB, totalMemoryGB)
            }
        }
    }
    
    deinit {
        stopMonitoring()
    }
}
