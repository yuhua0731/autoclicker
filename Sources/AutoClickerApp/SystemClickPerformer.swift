import ApplicationServices
import AutoClickerCore
import CoreGraphics

final class SystemClickPerformer: ClickPerforming {
    func click(button: MouseButton) {
        let position = CGEvent(source: nil)?.location ?? .zero
        let cgButton: CGMouseButton = button == .left ? .left : .right
        let downType: CGEventType = button == .left ? .leftMouseDown : .rightMouseDown
        let upType: CGEventType = button == .left ? .leftMouseUp : .rightMouseUp

        CGEvent(
            mouseEventSource: nil,
            mouseType: downType,
            mouseCursorPosition: position,
            mouseButton: cgButton
        )?.post(tap: .cghidEventTap)

        CGEvent(
            mouseEventSource: nil,
            mouseType: upType,
            mouseCursorPosition: position,
            mouseButton: cgButton
        )?.post(tap: .cghidEventTap)
    }
}
