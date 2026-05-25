public struct HotKeyConfiguration: Equatable, Sendable {
    public let key: Character
    public let usesControl: Bool
    public let usesOption: Bool
    public let usesCommand: Bool
    public let usesShift: Bool

    public init(
        key: Character = "A",
        usesControl: Bool = true,
        usesOption: Bool = true,
        usesCommand: Bool = true,
        usesShift: Bool = false
    ) {
        self.key = Character(String(key).uppercased())
        self.usesControl = usesControl
        self.usesOption = usesOption
        self.usesCommand = usesCommand
        self.usesShift = usesShift
    }

    public var displayText: String {
        var text = ""
        if usesControl { text += "⌃" }
        if usesOption { text += "⌥" }
        if usesShift { text += "⇧" }
        if usesCommand { text += "⌘" }
        return text + String(key)
    }
}
