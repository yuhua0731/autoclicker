import Testing
@testable import AutoClickerCore

@Test func defaultHotKeyIsControlOptionCommandA() {
    #expect(HotKeyConfiguration().displayText == "⌃⌥⌘A")
}

@Test func hotKeyNormalizesKeyToUppercase() {
    let configuration = HotKeyConfiguration(key: "s", usesControl: false, usesOption: true, usesCommand: true, usesShift: true)

    #expect(configuration.key == "S")
    #expect(configuration.displayText == "⌥⇧⌘S")
}
