import AppKit

@MainActor
final class StatusBarController: NSObject {
    private let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
    private weak var viewModel: AppViewModel?

    init(viewModel: AppViewModel) {
        self.viewModel = viewModel
        super.init()
        item.button?.title = "AC"
        item.button?.target = self
        item.button?.action = #selector(toggle)
    }

    func update(isRunning: Bool) {
        item.button?.title = isRunning ? "AC●" : "AC"
    }

    @objc private func toggle() {
        viewModel?.toggle()
    }
}
