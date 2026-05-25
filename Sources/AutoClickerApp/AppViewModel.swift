import ApplicationServices
import AppKit
import AutoClickerCore
import Foundation

@MainActor
final class AppViewModel: ObservableObject {
    @Published var intervalText = "100"
    @Published var selectedButton: MouseButton = .left
    @Published var hotKeyKeyText = "A"
    @Published var hotKeyUsesControl = true
    @Published var hotKeyUsesOption = true
    @Published var hotKeyUsesCommand = true
    @Published var hotKeyUsesShift = false
    @Published private(set) var isRunning = false
    @Published private(set) var hasAccessibilityPermission = AXIsProcessTrusted()
    @Published private(set) var hotKeyDescription = HotKeyConfiguration().displayText
    let appVersion: String

    private let scheduler: ClickScheduler
    private var hotKeyController: HotKeyController?
    private var statusBarController: StatusBarController?

    init(performer: ClickPerforming = SystemClickPerformer()) {
        scheduler = ClickScheduler(performer: performer)
        appVersion = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.0.0"
    }

    func startStatusBar() {
        guard statusBarController == nil else {
            return
        }
        let controller = StatusBarController(viewModel: self)
        controller.update(isRunning: isRunning)
        statusBarController = controller
    }

    func startHotKey() {
        guard hotKeyController == nil else {
            return
        }
        let controller = HotKeyController { [weak self] in
            self?.toggle()
        }
        hotKeyController = controller
        applyHotKey()
    }

    func applyHotKey() {
        let configuration = hotKeyConfiguration
        hotKeyDescription = configuration.displayText
        hotKeyController?.register(configuration)
    }

    func refreshPermission() {
        hasAccessibilityPermission = AXIsProcessTrusted()
    }

    func requestPermission() {
        let options = ["AXTrustedCheckOptionPrompt": true] as CFDictionary
        hasAccessibilityPermission = AXIsProcessTrustedWithOptions(options)
    }

    func toggle() {
        isRunning ? stop() : start()
    }

    func start() {
        refreshPermission()
        guard hasAccessibilityPermission else {
            requestPermission()
            return
        }
        scheduler.start(configuration: configuration)
        isRunning = true
        statusBarController?.update(isRunning: true)
    }

    func stop() {
        scheduler.stop()
        isRunning = false
        statusBarController?.update(isRunning: false)
    }

    var configuration: ClickConfiguration {
        ClickConfiguration(
            intervalMilliseconds: Int(intervalText) ?? 100,
            button: selectedButton
        )
    }

    private var hotKeyConfiguration: HotKeyConfiguration {
        let key = hotKeyKeyText.first ?? "A"
        let hasAnyModifier = hotKeyUsesControl || hotKeyUsesOption || hotKeyUsesCommand || hotKeyUsesShift
        return HotKeyConfiguration(
            key: key,
            usesControl: hasAnyModifier ? hotKeyUsesControl : true,
            usesOption: hotKeyUsesOption,
            usesCommand: hotKeyUsesCommand,
            usesShift: hotKeyUsesShift
        )
    }
}
