import AutoClickerCore
import Carbon
import Foundation

@MainActor
final class HotKeyController {
    private static let signature = fourCharacterCode("ATCK")
    nonisolated(unsafe) private static var currentHandler: (() -> Void)?
    nonisolated(unsafe) private static var eventHandlerRef: EventHandlerRef?

    private var hotKeyRef: EventHotKeyRef?
    private let handler: () -> Void

    init(handler: @escaping () -> Void) {
        self.handler = handler
    }

    func register(_ configuration: HotKeyConfiguration) {
        unregister()
        Self.installEventHandlerIfNeeded()
        Self.currentHandler = handler

        let hotKeyID = EventHotKeyID(signature: Self.signature, id: 1)
        var ref: EventHotKeyRef?
        let status = RegisterEventHotKey(
            UInt32(keyCode(for: configuration.key)),
            carbonModifiers(for: configuration),
            hotKeyID,
            GetApplicationEventTarget(),
            0,
            &ref
        )
        if status == noErr {
            hotKeyRef = ref
        }
    }

    func unregister() {
        if let hotKeyRef {
            UnregisterEventHotKey(hotKeyRef)
            self.hotKeyRef = nil
        }
    }

    private static func installEventHandlerIfNeeded() {
        guard eventHandlerRef == nil else {
            return
        }
        var eventType = EventTypeSpec(eventClass: OSType(kEventClassKeyboard), eventKind: OSType(kEventHotKeyPressed))
        InstallEventHandler(
            GetApplicationEventTarget(),
            { _, event, _ in
                var hotKeyID = EventHotKeyID()
                let status = GetEventParameter(
                    event,
                    EventParamName(kEventParamDirectObject),
                    EventParamType(typeEventHotKeyID),
                    nil,
                    MemoryLayout<EventHotKeyID>.size,
                    nil,
                    &hotKeyID
                )
                guard status == noErr, hotKeyID.signature == HotKeyController.signature else {
                    return status
                }
                DispatchQueue.main.async {
                    HotKeyController.currentHandler?()
                }
                return noErr
            },
            1,
            &eventType,
            nil,
            &eventHandlerRef
        )
    }
}

private func carbonModifiers(for configuration: HotKeyConfiguration) -> UInt32 {
    var modifiers: UInt32 = 0
    if configuration.usesControl { modifiers |= UInt32(controlKey) }
    if configuration.usesOption { modifiers |= UInt32(optionKey) }
    if configuration.usesCommand { modifiers |= UInt32(cmdKey) }
    if configuration.usesShift { modifiers |= UInt32(shiftKey) }
    return modifiers
}

private func keyCode(for key: Character) -> Int {
    switch String(key).uppercased() {
    case "A": return kVK_ANSI_A
    case "B": return kVK_ANSI_B
    case "C": return kVK_ANSI_C
    case "D": return kVK_ANSI_D
    case "E": return kVK_ANSI_E
    case "F": return kVK_ANSI_F
    case "G": return kVK_ANSI_G
    case "H": return kVK_ANSI_H
    case "I": return kVK_ANSI_I
    case "J": return kVK_ANSI_J
    case "K": return kVK_ANSI_K
    case "L": return kVK_ANSI_L
    case "M": return kVK_ANSI_M
    case "N": return kVK_ANSI_N
    case "O": return kVK_ANSI_O
    case "P": return kVK_ANSI_P
    case "Q": return kVK_ANSI_Q
    case "R": return kVK_ANSI_R
    case "S": return kVK_ANSI_S
    case "T": return kVK_ANSI_T
    case "U": return kVK_ANSI_U
    case "V": return kVK_ANSI_V
    case "W": return kVK_ANSI_W
    case "X": return kVK_ANSI_X
    case "Y": return kVK_ANSI_Y
    case "Z": return kVK_ANSI_Z
    case "0": return kVK_ANSI_0
    case "1": return kVK_ANSI_1
    case "2": return kVK_ANSI_2
    case "3": return kVK_ANSI_3
    case "4": return kVK_ANSI_4
    case "5": return kVK_ANSI_5
    case "6": return kVK_ANSI_6
    case "7": return kVK_ANSI_7
    case "8": return kVK_ANSI_8
    case "9": return kVK_ANSI_9
    default: return kVK_ANSI_A
    }
}

private func fourCharacterCode(_ text: String) -> OSType {
    text.utf8.reduce(0) { ($0 << 8) + OSType($1) }
}
