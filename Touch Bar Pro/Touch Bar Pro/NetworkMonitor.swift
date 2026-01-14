//
//  NetworkMonitor.swift
//  Touch Bar Pro
//网络监控
//  Created by mac on 2026/1/10.
//

import SwiftUI
import Network
import CoreBluetooth
import Combine

class NetworkMonitor: NSObject, ObservableObject, CBCentralManagerDelegate {
    static let shared = NetworkMonitor()
    
    // MARK: - Published Properties (UI绑定的状态)
    // 网络状态
    @Published var isEthernetConnected: Bool = false
    @Published var isWifiConnected: Bool = false
    // 蓝牙状态
    @Published var isBluetoothPoweredOn: Bool = false
    @Published var isBluetoothDeviceConnected: Bool = false
    @Published var connectedBluetoothDevices: [String] = []
    
    // MARK: - Private Properties
    private let networkMonitor = NWPathMonitor()
    private var bluetoothManager: CBCentralManager!
    private var connectedPeripherals: [CBPeripheral] = []
    private let monitorQueue = DispatchQueue(label: "NetworkMonitorQueue")
    private var scanTimer: Timer?
    
    // MARK: - Initialization
    private override init() {
        super.init()
        print("🔧 [NetworkMonitor] 初始化监控器")
        setupNetworkMonitoring()
        setupBluetoothMonitoring()
    }
    
    // MARK: - 网络状态监控
    private func setupNetworkMonitoring() {
        networkMonitor.pathUpdateHandler = { [weak self] path in
            DispatchQueue.main.async {
                let isSatisfied = path.status == .satisfied
                let usesWifi = path.usesInterfaceType(.wifi)
                // 统一逻辑：只有网络连通且使用的是Wi-Fi接口，才判定为Wi-Fi已连接
                self?.isWifiConnected = isSatisfied && usesWifi
                self?.isEthernetConnected = path.usesInterfaceType(.wiredEthernet)
                
                print("📶 [NetworkMonitor] 网络状态 - 连通: \(isSatisfied), 使用Wi-Fi: \(usesWifi) -> isWifiConnected: \(isSatisfied && usesWifi)")
            }
        }
        networkMonitor.start(queue: monitorQueue)
    }
    
    // MARK: - 蓝牙状态监控
    private func setupBluetoothMonitoring() {
        DispatchQueue.main.async { [weak self] in
            self?.bluetoothManager = CBCentralManager(delegate: self, queue: nil, options: [CBCentralManagerOptionShowPowerAlertKey: false])
            print("📱 [NetworkMonitor] 蓝牙管理器初始化完成")
        }
    }
    
    // MARK: - CBCentralManagerDelegate
    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        let isPoweredOn = central.state == .poweredOn
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.isBluetoothPoweredOn = isPoweredOn
            print("📱 [NetworkMonitor] 蓝牙硬件状态更新: \(self.stringFromBluetoothState(central.state)) -> isBluetoothPoweredOn: \(isPoweredOn)")
            
            if isPoweredOn {
                self.startBluetoothDeviceMonitoring()
            } else {
                self.stopBluetoothDeviceMonitoring()
                self.connectedPeripherals.removeAll()
                self.isBluetoothDeviceConnected = false
                self.connectedBluetoothDevices.removeAll()
                print("📱 [NetworkMonitor] 蓝牙已关闭，清空设备列表")
            }
        }
    }
    
    // MARK: - 蓝牙设备监控
    private func startBluetoothDeviceMonitoring() {
        // 停止之前的定时器
        scanTimer?.invalidate()
        
        // 立即扫描一次
        self.scanForConnectedDevices()
        
        // 设置定时器，每5秒扫描一次已连接的设备
        scanTimer = Timer.scheduledTimer(withTimeInterval: 5.0, repeats: true) { [weak self] _ in
            self?.scanForConnectedDevices()
        }
    }
    
    private func stopBluetoothDeviceMonitoring() {
        scanTimer?.invalidate()
        scanTimer = nil
    }
    
    /// 扫描所有已连接的蓝牙设备
    private func scanForConnectedDevices() {
        guard bluetoothManager.state == .poweredOn else { return }
        
        // 扫描所有已连接的设备，不限制服务UUID
        let connectedDevices = bluetoothManager.retrieveConnectedPeripherals(withServices: [])
        
        DispatchQueue.main.async {
            self.connectedPeripherals = connectedDevices
            self.isBluetoothDeviceConnected = !connectedDevices.isEmpty
            
            // 更新设备名称列表
            self.connectedBluetoothDevices = connectedDevices.map {
                $0.name ?? "未知设备 (\($0.identifier.uuidString.prefix(8)))"
            }
            
            print("发现已连接蓝牙设备: \(connectedDevices.count) 个")
            if !connectedDevices.isEmpty {
                print("设备列表: \(self.connectedBluetoothDevices)")
            }
        }
    }
    
    // MARK: - 设备连接/断开回调
    func centralManager(_ central: CBCentralManager, didConnect peripheral: CBPeripheral) {
        DispatchQueue.main.async {
            if !self.connectedPeripherals.contains(where: { $0.identifier == peripheral.identifier }) {
                self.connectedPeripherals.append(peripheral)
                self.updateBluetoothConnectionStatus()
                print("蓝牙设备已连接: \(peripheral.name ?? "未知设备")")
            }
        }
    }
    
    func centralManager(_ central: CBCentralManager, didDisconnectPeripheral peripheral: CBPeripheral, error: Error?) {
        DispatchQueue.main.async {
            self.connectedPeripherals.removeAll { $0.identifier == peripheral.identifier }
            self.updateBluetoothConnectionStatus()
            print("蓝牙设备已断开: \(peripheral.name ?? "未知设备")")
        }
    }
    
    private func updateBluetoothConnectionStatus() {
        self.isBluetoothDeviceConnected = !self.connectedPeripherals.isEmpty
        self.connectedBluetoothDevices = self.connectedPeripherals.map {
            $0.name ?? "未知设备 (\($0.identifier.uuidString.prefix(8)))"
        }
    }
    
    // MARK: - 工具方法
    private func stringFromBluetoothState(_ state: CBManagerState) -> String {
        switch state {
        case .unknown: return "未知"
        case .resetting: return "重置中"
        case .unsupported: return "不支持"
        case .unauthorized: return "未授权"
        case .poweredOff: return "已关闭"
        case .poweredOn: return "已开启"
        @unknown default: return "未知状态"
        }
    }
    
    /// 获取当前主要网络连接类型
    var primaryConnectionType: String {
        if isEthernetConnected { return "有线网络" }
        if isWifiConnected { return "Wi-Fi" }
        return "无网络连接"
    }
    
    /// 提供一个综合的、易于理解的状态描述
    public var systemStatusDescription: String {
        return "系统状态: Wi-Fi: \(isWifiConnected ? "已连接" : "未连接"), 蓝牙: \(isBluetoothPoweredOn ? (isBluetoothDeviceConnected ? "已连接设备" : "已开启") : "已关闭")"
    }
    
    /// 手动刷新状态（可用于调试）
    public func refreshStatus() {
        print("🔄 [NetworkMonitor] 手动刷新状态")
        // 网络状态由 pathUpdateHandler 自动更新，这里主要触发一次蓝牙扫描
        if isBluetoothPoweredOn {
            self.scanForConnectedDevices()
        }
    }
    
    /// 停止所有监控
    func stopMonitoring() {
        networkMonitor.cancel()
        stopBluetoothDeviceMonitoring()
    }
    
    deinit {
        stopMonitoring()
    }
}
