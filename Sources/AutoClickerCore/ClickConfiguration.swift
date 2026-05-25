public enum MouseButton: String, CaseIterable, Equatable, Sendable {
    case left
    case right
}

public struct ClickConfiguration: Equatable, Sendable {
    public static let minimumIntervalMilliseconds = 10
    public static let maximumIntervalMilliseconds = 60_000

    public let intervalMilliseconds: Int
    public let button: MouseButton

    public init(intervalMilliseconds: Int = 100, button: MouseButton = .left) {
        self.intervalMilliseconds = min(
            Self.maximumIntervalMilliseconds,
            max(Self.minimumIntervalMilliseconds, intervalMilliseconds)
        )
        self.button = button
    }
}
