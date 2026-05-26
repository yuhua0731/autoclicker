public enum AppLanguage: String, CaseIterable, Identifiable, Sendable {
    case english = "en"
    case chinese = "zh-Hans"

    public var id: String { rawValue }

    public var displayName: String {
        switch self {
        case .english: "English"
        case .chinese: "中文"
        }
    }

    public var text: InterfaceText {
        switch self {
        case .english:
            InterfaceText(
                running: "Running",
                stopped: "Stopped",
                language: "Language",
                interval: "Interval",
                button: "Button",
                leftButton: "Left",
                rightButton: "Right",
                hotkey: "Hotkey",
                apply: "Apply",
                permission: "Permission",
                permissionEnabled: "Accessibility enabled",
                permissionNeeded: "Accessibility needed",
                grant: "Grant",
                startButton: "Start",
                stopButton: "Stop",
                refreshPermission: "Refresh Permission",
                versionPrefix: "Version"
            )
        case .chinese:
            InterfaceText(
                running: "运行中",
                stopped: "已停止",
                language: "语言",
                interval: "间隔",
                button: "鼠标键",
                leftButton: "左键",
                rightButton: "右键",
                hotkey: "快捷键",
                apply: "应用",
                permission: "权限",
                permissionEnabled: "辅助功能已启用",
                permissionNeeded: "需要辅助功能权限",
                grant: "授权",
                startButton: "开始",
                stopButton: "停止",
                refreshPermission: "刷新权限",
                versionPrefix: "版本"
            )
        }
    }

    public static func systemDefault(preferredLanguages: [String]) -> AppLanguage {
        guard let first = preferredLanguages.first else {
            return .english
        }
        return first.lowercased().hasPrefix("zh") ? .chinese : .english
    }
}

public struct InterfaceText: Equatable, Sendable {
    public let running: String
    public let stopped: String
    public let language: String
    public let interval: String
    public let button: String
    public let leftButton: String
    public let rightButton: String
    public let hotkey: String
    public let apply: String
    public let permission: String
    public let permissionEnabled: String
    public let permissionNeeded: String
    public let grant: String
    public let startButton: String
    public let stopButton: String
    public let refreshPermission: String
    public let versionPrefix: String
}
